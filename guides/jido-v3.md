# Move the keyed manager to Jido core

Use this procedure for the experimental v3 profile. For a v2 application,
check the [v2 migration limits](#v2-migration-limits) first.

[Jido #692](https://github.com/agentjido/jido/pull/692) added the keyed
manager in commit `3439f1b9`. The first planned Hex version is
`3.0.0-beta.4`. The published `3.0.0-beta.3` lacks the manager. Until a
compatible release passes the consumer checks, use the Git revision below
for tests. Keep the standalone profile and its pinned CI job available.

## Change the dependencies

Before the change, the application uses two local checkouts.

```elixir
[
  {:jido, path: System.fetch_env!("JIDO_CLUSTER_JIDO_PATH")},
  {:jido_cluster, path: System.fetch_env!("JIDO_CLUSTER_PATH")}
]
```

After the change, only core supplies `Jido.Cluster.InstanceManager` and
`Jido.Cluster.Topology`. This revision also includes the later Cluster
features from Jido PRs #693 and #695 through #698.

```elixir
[
  {:jido, github: "agentjido/jido", ref: "00d3018884b51f6f953fbb1c4652dc82aac4155a"}
]
```

Remove both path overrides and unset `JIDO_CLUSTER_PATH` and
`JIDO_CLUSTER_JIDO_PATH` in the shell, CI and release configuration.
Remove any explicit `:jido_cluster` application or release entry. Check
transitive dependencies for other users of the package. Once the planned
version ships, test `[{:jido, "~> 3.0.0-beta.4"}]` in a fresh build.

## Verify a clean consumer

Use a fresh application and the new dependency list. Run `mix deps.get`
and `mix deps.tree`. Confirm that the tree contains only one Jido and no
`jido_cluster`. Run the two-node scenario below. Select a key that
`Jido.Cluster.Topology.owner_node("park", key, nodes)` assigns to B.

1. Create the Agent from A and call it once. Check the saved count on B.
2. Remove B with `reconfigure/3`. Verify that a stale version returns
   `{:error, :conflict}`. Call from B and check that A has both visits.
3. Start a fresh group with automatic failover. Stop B after the first
   visit. Wait for the topology to exclude B. Check that the next call
   restores the count on A and that B cannot join again under its old name.
4. Run `MIX_ENV=prod mix release`. Check the release directory. Each of
   these commands must list one file under the Jido application.

```sh
find _build/prod/rel -name 'Elixir.Jido.Cluster.InstanceManager.beam'
find _build/prod/rel -name 'Elixir.Jido.Cluster.Topology.beam'
```

## Check a copy of the data

Stop all writers before you copy the Store. Keep the original for rollback.
For the standalone v3 profile, preserve the namespace, key IDs, Agent
modules, schemas and Store settings. Start one core manager on the copy.
Do not call `create/3` again for existing Agents.

- Compare a saved counter before and after activation. Confirm that one
  more visit increases it by one.
- Resume a waiting Turn with its matching Signal. Check that the original
  Turn ID commits once.
- On a separate key, read a retained result by its original Turn ID.
  Compare the revision and outcome. Call
  `Jido.acknowledge_turn_result(instance, address, turn_id)` before you
  start another Turn on that key.

Stop if any check fails. Stop the test group before you restore the old
release and its untouched Store. Never let two authorities write to one
Store. Never share data between v2 and v3 writers.

## V2 migration limits

Keep `:jido_cluster` with `{:jido, "~> 2.4"}` if you depend on v2 behavior
that you have not verified in core. The default build and the
[v2.x branch](https://github.com/agentjido/jido_cluster/tree/v2.x)
support this path. Unset `JIDO_CLUSTER_JIDO_PATH` for v2.

V2 Agent definitions and `Jido.Storage` records need an application-specific
conversion. Export domain values from a snapshot. For example, map a v2
counter key to a stable string ID and import its count through a v3 Agent
route into a new Store. Compare the counts before you resume traffic.
This procedure does not convert pending v2 work into v3 Turns.

| Standalone v2 behavior | What to check in the pinned core revision |
| --- | --- |
| PID lookup and lazy creation | Create explicitly. Use `get/2` to activate and `whereis/2` to look up a PID. A move invalidates the PID. |
| Arbitrary keys | Supply a stable, unique string encoder with `:key_id`. Dynamic keys require Store scans. |
| Keyed cast, stop, stats and supervisor lookup | Check `cast/3`, `stop/2` and `stats/1` against your callers. Core reports Mesh statistics. Keep v2 for `supervisor_name/1`. |
| Synchronous standby acknowledgements and promotion | Core `standby: 1` restores from the Store after owner loss. It gives no replica acknowledgement. |
| Automatic rebalancing on join | Configure candidates and cooldown. Core limits joins. V2 limits key moves per tick. |
| `:freeze` and `:soft_owner` | Disconnected participants cannot write through the authority. Core has no independent soft owner. |
| `:live_transfer` and `:hibernate_thaw` | Core restores from the Store on demand or with `warm: true`. |
| Bedrock per-key leases, renewal and fence tokens | A core authority lease covers the namespace. Keep v2 for per-key lease semantics. |
| ETS, Mnesia, Postgres and Bedrock storage adapters | Core uses different Store records. Its Bedrock adapter is experimental. |
| `ClusterFormation` with libcluster or dns_cluster | Configure `Jido.Cluster.Formation` and add the discovery dependency. Membership is separate. |
| V2 topology, errors, telemetry and legacy `JidoCluster.*` modules | Core Topology provides only `owner_node/3`. Check empty membership, quorum and leader logic, error handling and event consumers. |

See the [core clustering guide](https://github.com/agentjido/jido/blob/00d3018884b51f6f953fbb1c4652dc82aac4155a/docs/guides/fixed-home-clustering.md)
for the exact options and recovery limits.

## Reproduce the standalone baseline

Use a separate checkout of [Jido at `8288af0a`](https://github.com/agentjido/jido/commit/8288af0acbcbc756fb3df86f691470d801ab44d8).
This is the revision in `.github/workflows/jido-v3.yml`. A newer checkout
with the core manager would define the same modules twice. Run these
commands from the standalone repository in a separate shell.

```sh
export JIDO_CLUSTER_JIDO_PATH=/absolute/path/to/pinned/jido
MIX_ENV=test mix deps.get --check-locked
mix test --warnings-as-errors
```

The two peer tests in `v3/test/jido_cluster/distributed/manager_test.exs`
exercise the original placement and recovery behavior. For the core-only
consumer, start `:jido` on each peer and use the same Guest definition.

## Start the participants

Use the same release on all trusted, connected nodes. Add the manager to
one application supervisor on the node that owns the Store. Keep its PID
for the life of the group. In this example `nodes` is an explicit list of
BEAM node names and `MyApp.Guest` is a durable Agent available on all nodes.

```elixir
alias Jido.Cluster.InstanceManager, as: Manager

{:ok, manager} =
  Supervisor.start_child(MyApp.Supervisor,
    {Manager, name: MyApp.Park, namespace: "park", keys: ["guest-1", "guest-2"],
     members: nodes, store: {Jido.Persistence.File, path: "/data/park"}})
```

On each participant, including the Store node if it hosts guests, run

```elixir
{:ok, _} = Supervisor.start_child(MyApp.Supervisor, {Jido, Manager.options(manager)})
```

Create each guest once. Use a string key on every subsequent call. To
recover a lost reply, choose a unique Turn ID and request a retained result.

```elixir
{:ok, address} = Manager.create(manager, "guest-1", MyApp.Guest)
signal = Jido.Signal.new!("park.visit", %{}, source: "/gate")
turn_id = signal.id
outcome = Manager.call(manager, "guest-1", signal, turn_id: turn_id, result_handoff: true)
```

On success, `outcome` contains a v3 `Jido.AgentServer.TurnResult`.
If the outcome is uncertain, [read the retained result](https://github.com/agentjido/jido/blob/00d3018884b51f6f953fbb1c4652dc82aac4155a/lib/jido.ex#L686)
with `Jido.turn_result(MyApp.Park, address, turn_id)`. Repeating the ID does
not deduplicate a call.

## Change placement

Start joining participants first. Read the current version and provide the
complete next owner set. Keep departing nodes online through the change.

```elixir
{:ok, version, _} = Manager.topology(manager)
{:ok, moved_keys} = Manager.reconfigure(manager, version, next_nodes)
```

A running request can return `:cluster_busy`. Wait for it to settle.
Check the membership version after any lost reply. A changed owner restores
its Agent from the Store on the next call. Other activations stay resident.
Keep the authority running even if its node no longer hosts guests.

## Recover after a member disconnects

The default is `failover: :manual`. To enable automatic failover, connect
every configured member to the manager node before you start the manager.
Add `failover: :automatic` to the manager's child options.

```elixir
{Manager, name: MyApp.Park, namespace: "park", keys: ["guest-1", "guest-2"],
 members: nodes, failover: :automatic,
 store: {Jido.Persistence.File, path: "/data/park"}}
```

When the manager loses its BEAM connection to a member, it revokes that
member's ownership, advances the topology version and assigns its keys to
survivors. This includes network partitions. Do not issue a handoff or
replay a call after a lost reply. Read the retained result by Turn ID.

A reconnected member can route calls. Its old workers cannot write. The
manager rejects attempts to restore that node name as an owner with
`{:error, :evicted_member}`. Stop the old instance and start a replacement
under a fresh node name before you add it. If the owner set is empty,
add a replacement with the current topology version to resume work.

A partition stops progress on nodes that cannot reach the authority.
The authority is a single point of failure. Stop all participants before
replacing it. Restore the catalogue and membership from application
configuration and use the same dedicated Store. Do not use this profile
for timers, external effects or automatic replacement of the authority.
