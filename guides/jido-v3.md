# Use the keyed manager with Jido v3

This profile is experimental. It requires a Jido checkout with
`Jido.Instance.Mesh`. Keep the default build for Jido v2. The two profiles
have separate source paths, build directories, tests and dependency locks.

The v3 integration job in `.github/workflows/jido-v3.yml` checks out
[Jido at `8288af0a`](https://github.com/agentjido/jido/commit/8288af0acbcbc756fb3df86f691470d801ab44d8).
Use that revision to reproduce the CI run.

## Run the two-node proof

From the root of this repository in the Jido workspace, run the commands
below. For a different layout, set `JIDO_CLUSTER_JIDO_PATH` to the absolute
path of your Jido checkout.

```sh
export JIDO_CLUSTER_JIDO_PATH="$(cd ../../jido_core/jido && pwd)"
MIX_ENV=test mix deps.get --check-locked
mix test --warnings-as-errors
```

For a separate application, set the same absolute environment variable for
all dependency and build commands. Set `JIDO_CLUSTER_PATH` to the absolute
path of this checkout. Add these entries to the application's dependencies
until the core API ships.

```elixir
[
  {:jido, path: System.fetch_env!("JIDO_CLUSTER_JIDO_PATH")},
  {:jido_cluster, path: System.fetch_env!("JIDO_CLUSTER_PATH")}
]
```

Unset `JIDO_CLUSTER_JIDO_PATH` for the default v2 package and its tests.

The suite in `v3/test/jido_cluster/distributed/manager_test.exs`
uses two real BEAM peers and a temporary file store. A call on A reaches
a guest on B. The operator removes B from the owner set. The next call
from B reaches the restored guest on A. Both visits count. A second test
halts B before any handoff. The manager automatically assigns the guest
to A and the next visit continues the saved count.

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
If the outcome is uncertain, [read the retained result](https://github.com/agentjido/jido/blob/8288af0acbcbc756fb3df86f691470d801ab44d8/lib/jido.ex#L868)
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

## Compatibility and recovery

V3 supports an explicit catalogue, synchronous calls, retained results,
Signal waits, planned moves and automatic recovery of a lost member's keys.
The standby, lease, automatic rebalance, storage adapter, arbitrary key and
PID lookup APIs remain in the v2 profile. A v2 Agent definition and its
saved data require a separate migration. Do not mix v2 and v3 writers.

A partition stops progress on nodes that cannot reach the authority.
The authority is a single point of failure. Stop all participants before
replacing it. Restore the catalogue and membership from application
configuration and use the same dedicated Store. Do not use this profile
for timers, external effects or automatic replacement of the authority.

Release the core API first. Then validate a published v3 constraint and
publish the compatible manager. Until then the local v3 profile has no
standalone Hex release.
