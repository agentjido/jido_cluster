defmodule JidoCluster.ExamplesAPITest do
  use Plumbline.APICase, async: true

  public_api Jido.Cluster.Examples.AbruptDeathCleanup do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.AbruptDeathCleanup.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.AbruptDeathCleanup.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!() :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.AcquiredTopology do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.AcquiredTopology.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.AcquiredTopology.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!() :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.AttachedDeployment do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.AttachedDeployment.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.BorrowedAndIncompatible do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.BorrowedAndIncompatible.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.BorrowedAndIncompatible.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!() :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.BoundedPublication do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.BoundedPublication.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.BoundedPublication.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!(term()) :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.BridgeRestart do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.BridgeRestart.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.BridgeRestart.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!() :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.Deployment.Worker do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function work_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
    @spec work_signal!() :: Jido.Signal.t()
    @spec work_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
  end

  public_api Jido.Cluster.Examples.DeploymentLifecycle do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.DeploymentLifecycle.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.DeploymentLifecycle.Independent do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.DeploymentLifecycle.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!() :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.Entities.Device do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!(term()) :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.Entities.Scope do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.EntityFirstActivation do
    @spec workload() :: {:error, term()} | {:ok, Jido.Cluster.Entity.t()}
  end

  public_api Jido.Cluster.Examples.EntityMixedDemand do
    @spec workload() :: {:error, term()} | {:ok, Jido.Cluster.Entity.t()}
  end

  public_api Jido.Cluster.Examples.EntityMixedDemand.Occupant do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.EntityMove do
    @spec workload() :: {:error, term()} | {:ok, Jido.Cluster.Entity.t()}
  end

  public_api Jido.Cluster.Examples.EnvelopeAndLoops do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.EnvelopeAndLoops.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.EnvelopeAndLoops.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!(term()) :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.IndependentProgress do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.IndependentProgress.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.IndependentProgress.Separate do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.InterestedEvents do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.InterestedEvents.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.InterestedEvents.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!(term()) :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.InterruptedDrain do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.InterruptedDrain.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.JournalAdapterChoice do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.JournalAdapterChoice.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.JournalRecovery.Worker do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function work_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
    @spec work_signal!() :: Jido.Signal.t()
    @spec work_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
  end

  public_api Jido.Cluster.Examples.LastSlot do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.LastSlot.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.LostAcquireReply do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.LostAcquireReply.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.LostAcquireReply.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!() :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.ManagedDeployment do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.ManagedDeployment.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.ProviderLifecycle do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.ProviderLifecycle.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.ProviderLifecycle.Independent do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.ProviderLifecycle.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!() :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.ReleaseGuard do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.ReleaseGuard.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.ReleaseGuard.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!() :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.RequestIdentity do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.RequestIdentity.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.SharedCapacity.Worker do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function work_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
    @spec work_signal!() :: Jido.Signal.t()
    @spec work_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
  end

  public_api Jido.Cluster.Examples.SharedCleanup do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.SharedCleanup.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.SharedCleanup.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!() :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.SharedDrain do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.SharedDrain.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.SharedHost do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.SharedHost.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.SubscriptionMove do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.SubscriptionMove.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.SubscriptionMove.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!() :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.TransitionCapacity do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.TransitionCapacity.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.TransitionCapacity.Occupant do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.UncertainAttachment do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.UncertainAttachment.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.UncertainAttachment.Recorder do
    @function cmd: 2
    @function new!: 0
    @function new: 0
    @function record_signal: 1
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec record_signal!() :: Jido.Signal.t()
    @spec record_signal(map(), keyword()) :: {:error, term()} | {:ok, Jido.Signal.t()}
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.UncertainJournalSource do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.UncertainJournalSource.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Examples.UnknownJournalWrite do
    @function child_spec: 1
    @function cmd: 2
    @function new!: 1
    @function new: 1
    @function new_agent!: 0
    @function new_agent: 0
    @function topology: 0
    @spec cmd(Jido.Agent.instance(), Jido.Signal.t(), keyword()) ::
            {:error, term()} | {:ok, Jido.Agent.instance(), [struct()]}
    @spec complete_schema() :: Zoi.schema()
    @spec definition() :: Jido.Agent.definition()
    @spec domain_schema() :: Zoi.schema()
    @spec new_agent!(keyword() | map()) :: Jido.Agent.instance() | no_return()
    @spec new_agent(keyword() | map()) :: {:error, Exception.t()} | {:ok, Jido.Agent.instance()}
    @spec owner() :: Jido.Agent.definition()
    @spec route_action!(String.t()) :: module()
    @spec vsn() :: pos_integer()
  end

  public_api Jido.Cluster.Examples.UnknownJournalWrite.Cluster do
    @function config: 0
    @function start_link: 0
    @spec child_spec(keyword()) :: Supervisor.child_spec()
    @spec config(keyword()) :: {:error, term()} | {:ok, Jido.Cluster.Instance.Config.t()}
    @spec start_link(keyword()) :: Supervisor.on_start()
  end
end
