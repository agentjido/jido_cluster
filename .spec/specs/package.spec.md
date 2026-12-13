# Package

Current-truth package contract for the alpha `Jido.Cluster.*` connected-BEAM
runtime.

## Intent

This subject captures the high-level public surface and scope of `jido_cluster`
while the clustered ownership and failover model is still evolving.

`jido_cluster` is a library embedded in the user's OTP release. It may run in a
Phoenix application or a headless worker application, but it is not a standalone
service and it is not the higher-level `jido_fabric` runtime.

```spec-meta
id: jido_cluster.package
kind: package
status: active
summary: Alpha connected-BEAM package surface for clustered Jido agents.
surface:
  - mix.exs
  - mix.lock
  - .github/workflows/jido-v3.yml
  - v3/mix.lock
  - v3/lib/jido/cluster/instance_manager.ex
  - v3/lib/jido/cluster/topology.ex
  - v3/support/guest.ex
  - v3/test/test_helper.exs
  - v3/test/jido_cluster/distributed/manager_test.exs
  - guides/jido-v3.md
  - README.md
  - lib/jido/cluster.ex
  - lib/jido/cluster/instance_manager.ex
  - lib/jido/cluster/topology.ex
```

## Requirements

```spec-requirements
- id: jido_cluster.package.alpha_status
  statement: The package README shall state that jido_cluster is alpha-quality and not ready for production use.
  priority: must
  stability: stable

- id: jido_cluster.package.public_namespace
  statement: The preferred public namespace shall be Jido.Cluster.* while legacy JidoCluster.* modules may remain as compatibility shims.
  priority: must
  stability: stable

- id: jido_cluster.package.connected_beam_runtime
  statement: The package shall target connected-BEAM keyed agent ownership, routing, and conservative rebalancing as its primary runtime scope.
  priority: must
  stability: evolving

- id: jido_cluster.package.deployment_model
  statement: The package README shall describe that the deployable unit is the user's OTP release, with Phoenix and headless worker apps as supported embedding models.
  priority: must
  stability: evolving

- id: jido_cluster.package.narrow_non_goals
  statement: The package README shall state that multi-cluster federation, identity fabric behavior, semantic memory, N followers, quorum acknowledgement, and domain actor frameworks are outside the public jido_cluster scope.
  priority: must
  stability: evolving

- id: jido_cluster.package.v3_placement
  statement: The opt-in Jido v3 build shall route string keys through core Address placement and preserve committed state across a planned ownership change.
  priority: must
  stability: evolving

- id: jido_cluster.package.v3_failover
  statement: With automatic failover enabled, the v3 manager shall recover the committed state of a disconnected owner's keys on the next call to a surviving member while the authority remains available.
  priority: must
  stability: evolving

- id: jido_cluster.package.dependency_sources
  statement: Default dependency resolution shall use compatible released Jido and Bedrock versions, with sibling paths available only by explicit environment opt-in.
  priority: must
  stability: stable
```

## Verification

```spec-verification
- kind: test_file
  target: v3/test/jido_cluster/distributed/manager_test.exs
  covers:
    - jido_cluster.package.v3_placement
    - jido_cluster.package.v3_failover

- kind: readme_file
  target: README.md
  covers:
    - jido_cluster.package.alpha_status
    - jido_cluster.package.public_namespace
    - jido_cluster.package.connected_beam_runtime
    - jido_cluster.package.deployment_model
    - jido_cluster.package.narrow_non_goals

- kind: source_file
  target: mix.exs
  covers:
    - jido_cluster.package.dependency_sources

- kind: source_file
  target: lib/jido/cluster.ex
  covers:
    - jido_cluster.package.public_namespace

- kind: source_file
  target: lib/jido/cluster/instance_manager.ex
  covers:
    - jido_cluster.package.public_namespace
```
