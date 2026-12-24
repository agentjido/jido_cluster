defmodule JidoCluster.PublicAPITest do
  use Plumbline.APICase, async: true

  public_api Jido.Cluster do
    @function await: 2
    @function call: 3
    @function publish: 4
    @macro __using__: 1
    @spec acquire_host(atom(), node(), keyword()) :: {:error, term()} | {:ok, map()}
    @spec await(atom(), String.t(), non_neg_integer()) :: {:error, term()} | {:ok, map()}
    @spec call(atom(), Jido.Agent.Ref.t(), Jido.Signal.t(), timeout()) :: term()
    @spec claims(atom()) :: [map()]
    @spec config(atom()) :: {:ok, Jido.Cluster.Instance.Config.t()}
    @spec connected_nodes() :: [node()]
    @spec deploy(atom(), Jido.Topology.Instance.t(), keyword()) :: {:error, term()} | {:ok, map()}
    @spec drain(atom(), node(), keyword()) :: {:error, term()} | {:ok, map()}
    @spec enable_host(atom(), node(), keyword()) :: {:error, term()} | {:ok, map()}
    @spec federation_status(atom(), String.t()) :: {:error, term()} | {:ok, map()}
    @spec host_status(atom(), node()) :: {:error, term()} | {:ok, map()}
    @spec lookup(atom(), Jido.Agent.Ref.t()) :: {:error, term()} | {:ok, map()}
    @spec operation(atom(), String.t()) :: {:error, term()} | {:ok, map()}
    @spec plan(atom(), Jido.Topology.Instance.t()) :: {:error, term()} | {:ok, map()}
    @spec publish(atom(), String.t(), String.t() | atom(), Jido.Signal.t(), timeout()) ::
            {:error, term()} | {:ok, map()}
    @spec reconcile(atom()) :: :ok | {:error, term()}
    @spec ref(atom(), String.t(), String.t() | atom()) :: {:error, term()} | {:ok, Jido.Agent.Ref.t()}
    @spec release_host(atom(), node(), keyword()) :: {:error, term()} | {:ok, map()}
    @spec request_id(atom()) :: map() | {:error, atom() | tuple()}
    @spec status(atom()) :: map()
    @spec status(atom(), String.t()) :: {:error, term()} | {:ok, map()}
    @spec stop(atom(), String.t(), keyword()) :: {:error, term()} | {:ok, map()}
  end

  public_api Jido.Cluster.Activation do
    @function child_spec: 1
    @function claim_resource: 3
    @function settle_resource: 3
    @spec authorize(map(), pid()) :: :ok | {:error, term()}
    @spec authorize_resource(map(), pid(), String.t(), non_neg_integer()) :: :ok | {:error, term()}
    @spec claim(map() | nil, pid()) :: :ok | {:error, term()}
    @spec claim_resource(map(), pid(), String.t(), non_neg_integer()) :: :ok | {:error, term()}
    @spec cleanup(map()) :: :ok | {:error, term()}
    @spec close(map() | nil, pid()) :: :ok | {:error, term()}
    @spec close_resource(map(), pid(), node(), String.t(), non_neg_integer()) ::
            :ok | {:error, term()}
    @spec inspect(map()) :: {:error, term()} | {:ok, :settled | {:active, pid()}}
    @spec new({String.t(), String.t()}, String.t()) :: map()
    @spec prepare_resource(map(), pid(), node(), String.t(), pos_integer()) :: :ok | {:error, term()}
    @spec resource(map(), pid(), node(), String.t()) ::
            {:error, term()} | {:ok, :settled | :unstarted | {:active, pid()}}
    @spec resource_state(map(), pid(), node(), String.t()) :: {:error, term()} | {:ok, map()}
    @spec resources(map(), pid()) :: {:error, term()} | {:ok, [{node(), String.t()}]}
    @spec settle(map() | nil, pid()) :: :ok | {:error, term()}
    @spec settle_resource(map(), pid(), String.t(), non_neg_integer()) :: :ok | {:error, term()}
    @spec start_link(keyword()) :: GenServer.on_start()
    @spec unstarted(map()) :: :ok | {:error, term()}
  end

  public_api Jido.Cluster.Admission do
    @spec available_hosts(t()) :: [map()]
    @spec bind_host(t(), String.t(), node(), String.t()) :: {:error, term()} | {:ok, t(), [map()]}
    @spec claims(t()) :: [map()]
    @spec enable(t(), node()) :: t()
    @spec exclude(t(), node()) :: t()
    @spec mark(t(), String.t(), :active | :uncertain) :: t()
    @spec new(term(), [map()]) :: {:error, term()} | {:ok, t()}
    @spec release(t(), String.t(), term()) :: {:error, term()} | {:ok, t()}
    @spec reserve(t(), String.t(), %{required(Jido.Agent.Ref.t()) => node()}, String.t()) ::
            {:error, term()} | {:ok, t()}
    @spec retire(t(), String.t(), %{required(Jido.Agent.Ref.t()) => node()}, term()) ::
            {:error, term()} | {:ok, t()}
    @spec uncertain_deployment(t(), String.t()) :: t()
    @struct claims: :optional,
            excluded: :optional,
            hosts: :optional,
            provider_pending: :optional,
            requests: :optional,
            scope: :optional
    @type t() :: %Jido.Cluster.Admission{
            claims: term(),
            excluded: term(),
            hosts: term(),
            provider_pending: term(),
            requests: term(),
            scope: term()
          }
  end

  public_api Jido.Cluster.Drain do
    @spec demand(Jido.Topology.Instance.t(), String.t(), map()) :: map()
    @spec plan(Jido.Cluster.Admission.t(), map(), node(), String.t()) ::
            {:error, term()} | {:ok, Jido.Cluster.Admission.t(), [map()]}
  end

  public_api Jido.Cluster.Entity do
    @function call: 4
    @spec call(atom(), t(), term(), Jido.Signal.t(), timeout()) :: term()
    @spec ensure(atom(), t(), term()) :: {:error, term()} | {:ok, map()}
    @spec limits() :: map()
    @spec lookup(atom(), t(), term()) :: {:error, term()} | {:ok, map()}
    @spec new(keyword()) :: {:error, term()} | {:ok, t()}
    @spec ref(atom(), t(), term()) :: {:error, term()} | {:ok, Jido.Agent.Ref.t()}
    @spec topology(t(), term()) :: {:error, term()} | {:ok, Jido.Topology.Instance.t()}
    @struct agent: :required,
            definition_id: :required,
            initial_state: :required,
            keyspace: :required,
            requirements: :required
    @type t() :: %Jido.Cluster.Entity{
            agent: Jido.Agent.definition() | module(),
            definition_id: String.t(),
            initial_state: map(),
            keyspace: String.t() | nil,
            requirements: [String.t()]
          }
  end

  public_api Jido.Cluster.Entity.Identity do
    @spec id(String.t(), String.t() | nil, term()) :: {:error, atom()} | {:ok, String.t()}
    @spec limits() :: map()
    @spec parse(term()) :: {:error, :invalid_entity_id} | {:ok, map()}
    @spec validate(term(), String.t() | nil) :: :ok | {:error, :invalid_identity | :keyspace_mismatch}
  end

  public_api Jido.Cluster.Federation.Binding do
    @function attach: 1
    @function child_spec: 1
    @function detach: 1
    @spec attach(pid(), timeout()) :: :ok | {:error, term()}
    @spec detach(pid(), timeout()) :: :ok | {:error, term()}
    @spec id(tuple(), Jido.Agent.Ref.t()) :: String.t()
    @spec start_link(keyword()) :: GenServer.on_start()
    @spec status(pid()) :: map()
  end

  public_api Jido.Cluster.Federation.Bridge do
    @function child_spec: 1
    @function publish: 2
    @function status: 1
    @spec endpoint(pid()) :: map()
    @spec publish(map(), Jido.Signal.t(), timeout()) :: {:error, term()} | {:ok, map()}
    @spec set_targets(pid(), [map()]) :: :ok | {:error, term()}
    @spec start_link(keyword()) :: GenServer.on_start()
    @spec status(pid(), timeout()) :: map()
    @spec work_owner(pid()) :: pid()
  end

  public_api Jido.Cluster.Federation.Channel do
    @spec validate(
            Jido.Cluster.Federation.Envelope.scope(),
            [String.t()],
            Jido.Cluster.Federation.Limits.t()
          ) :: :ok | {:error, :invalid_channel}
  end

  public_api Jido.Cluster.Federation.Connections do
    @spec open(map(), pid()) :: map()
    @spec status(map()) :: map()
    @spec targets([map()]) :: [map()]
    @spec transmit(map(), Jido.Cluster.Federation.Envelope.t()) ::
            {:error, term()} | {:ok, :appended | :duplicate}
    @spec validate([map()], map()) :: :ok | {:error, :invalid_destinations}
  end

  public_api Jido.Cluster.Federation.Declarations do
    @spec lower(map(), [struct()], [struct()]) :: {:error, Exception.t()} | {:ok, map()}
    @spec read(map()) :: {:error, Exception.t()} | {:ok, map()}
    @spec resolve(Jido.Topology.Instance.t(), String.t()) :: {:error, Exception.t()} | {:ok, [map()]}
  end

  public_api Jido.Cluster.Federation.Dedup do
    @spec admit(t(), identity(), integer()) ::
            {:duplicate | :new, t()} | {:error, :dedup_capacity, t()}
    @spec new(Jido.Cluster.Federation.Limits.t()) :: t()
    @spec size(t()) :: non_neg_integer()
    @struct entries: :optional, limit: :required, ttl_ms: :required
    @type identity() :: {String.t(), String.t()}
    @type t() :: %Jido.Cluster.Federation.Dedup{
            entries: %{required(identity()) => integer()},
            limit: pos_integer(),
            ttl_ms: pos_integer()
          }
  end

  public_api Jido.Cluster.Federation.Envelope do
    @spec bytes(t()) :: non_neg_integer()
    @spec identity(t()) :: {String.t(), String.t()}
    @spec new(scope(), String.t(), Jido.Signal.t(), Jido.Cluster.Federation.Limits.t()) ::
            {:error, atom()} | {:ok, t()}
    @spec validate(term(), scope(), [String.t()], Jido.Cluster.Federation.Limits.t()) ::
            {:error, atom()} | {:ok, Jido.Signal.t()}
    @struct export_id: :required,
            generation: :required,
            hops: :optional,
            scope: :required,
            signal: :required
    @type scope() :: {String.t(), String.t(), String.t()}
    @type t() :: %Jido.Cluster.Federation.Envelope{
            export_id: String.t(),
            generation: String.t(),
            hops: 1,
            scope: scope(),
            signal: Jido.Signal.t()
          }
  end

  public_api Jido.Cluster.Federation.Gate do
    @spec close(t()) :: :ok | {:error, :not_owner}
    @spec new(Jido.Cluster.Federation.Limits.t(), :inbound | :outbound) :: t()
    @spec release(t(), permit()) :: :ok | {:error, atom()}
    @spec reserve(t(), pos_integer()) :: {:error, atom()} | {:ok, permit()}
    @spec status(t()) :: map() | {:error, :closed}
    @struct byte_limit: :required, envelope_limit: :required, slots: :required, table: :required
    @type permit() :: {pos_integer(), reference()}
    @type t() :: %Jido.Cluster.Federation.Gate{
            byte_limit: pos_integer(),
            envelope_limit: pos_integer(),
            slots: pos_integer(),
            table: :ets.tid()
          }
  end

  public_api Jido.Cluster.Federation.Intent do
    @function new: 3
    @spec attaching(map(), String.t(), [map()]) :: {:error, term()} | {:ok, map()}
    @spec detaching(map() | nil) :: map() | nil
    @spec new(Jido.Topology.Instance.t(), map(), map(), non_neg_integer()) ::
            {:error, term()} | {:ok, map() | nil}
    @spec ready(map()) :: map()
    @spec replacement(map()) :: {:error, term()} | {:ok, map() | nil}
    @spec stopped(map() | nil) :: map() | nil
    @spec validate(term(), Jido.Topology.Instance.t(), map(), map()) :: :ok | {:error, term()}
  end

  public_api Jido.Cluster.Federation.Limits do
    @spec new(keyword()) :: {:error, :invalid_federation_limits} | {:ok, t()}
    @struct dedup_entries: :optional,
            dedup_ttl_ms: :optional,
            inbound_bytes: :optional,
            inbound_slots: :optional,
            max_envelope_bytes: :optional,
            max_hosts: :optional,
            outbound_bytes: :optional,
            outbound_slots: :optional
    @type t() :: %Jido.Cluster.Federation.Limits{
            dedup_entries: pos_integer(),
            dedup_ttl_ms: pos_integer(),
            inbound_bytes: pos_integer(),
            inbound_slots: pos_integer(),
            max_envelope_bytes: pos_integer(),
            max_hosts: pos_integer(),
            outbound_bytes: pos_integer(),
            outbound_slots: pos_integer()
          }
  end

  public_api Jido.Cluster.Federation.Mirror do
    @function child_spec: 1
    @function status: 1
    @spec attach(pid(), Jido.Agent.Ref.t(), pid()) :: :ok | {:error, term()}
    @spec cleanup(atom(), map() | nil, pid()) :: :ok | {:error, term()}
    @spec connect(pid(), [map()]) :: :ok | {:error, term()}
    @spec ensure(keyword()) :: {:error, term()} | {:ok, pid()}
    @spec lookup(atom(), map(), String.t()) :: {:error, :not_found} | {:ok, pid()}
    @spec publisher(pid()) :: {:error, term()} | {:ok, map()}
    @spec start_link(map()) :: GenServer.on_start()
    @spec status(pid(), timeout()) :: map()
    @spec stop(atom(), map(), pid(), String.t()) :: :ok | {:error, term()}
    @spec stop_generation(atom(), map(), pid(), String.t(), non_neg_integer()) ::
            :ok | {:error, term()}
  end

  public_api Jido.Cluster.Federation.Runtime do
    @spec before_move(map(), map(), map()) :: :ok | {:error, term()}
    @spec host_status(atom(), map(), String.t()) :: {:error, term()} | {:ok, map()}
    @spec observe(map()) :: {:error, term()} | {:ok, map()}
    @spec plan(
            Jido.Topology.Instance.t(),
            String.t(),
            map(),
            node(),
            Jido.Cluster.Federation.Limits.t()
          ) :: {:error, term()} | {:ok, [map()]}
    @spec publisher(map(), String.t() | atom()) :: {:error, term()} | {:ok, map()}
    @spec receiver(pid()) :: {:ok, map()}
    @spec setup(map(), pid(), map()) :: :ok | {:error, term()}
    @spec status(map()) :: {:error, term()} | {:ok, map()}
  end

  public_api Jido.Cluster.Federation.Transition do
    @spec new(map(), map(), [map()]) :: {:error, term()} | {:ok, map(), map()}
    @spec validate(term(), map(), map(), [String.t()]) :: :ok | {:error, term()}
  end

  public_api Jido.Cluster.Federation.Transport do
    @callback transmit(term(), Jido.Cluster.Federation.Envelope.t()) ::
                {:error, term()} | {:ok, :appended | :duplicate}
  end

  public_api Jido.Cluster.Federation.Transport.Connected do
    @function child_spec: 1
    @spec endpoint(pid()) :: map()
    @spec start_link(keyword()) :: GenServer.on_start()
    @spec status(pid()) :: map()
    @spec transmit(map(), Jido.Cluster.Federation.Envelope.t()) ::
            {:error, term()} | {:ok, :appended | :duplicate}
  end

  public_api Jido.Cluster.Federation.Transport.Receiver do
    @function child_spec: 1
    @function status: 1
    @spec endpoint(pid()) :: map()
    @spec open(pid()) :: {:error, term()} | {:ok, reference()}
    @spec start_link(keyword()) :: GenServer.on_start()
    @spec status(pid(), timeout()) :: map()
  end

  public_api Jido.Cluster.HostProvider do
    @callback acquire(Jido.Cluster.HostProvider.Step.t(), keyword()) ::
                {:error, failure()} | {:ok, Jido.Cluster.HostProvider.Resource.t()}
    @callback discover({String.t(), String.t()}, pos_integer(), keyword()) ::
                {:error, term()} | {:ok, [Jido.Cluster.HostProvider.Resource.t()]}
    @callback inspect(Jido.Cluster.HostProvider.Step.t(), keyword()) :: observation()
    @callback release(Jido.Cluster.HostProvider.Resource.t(), keyword()) :: :ok | {:error, failure()}
    @callback validate_options(keyword()) :: :ok | {:error, term()}
    @optional_callbacks discover: 3
    @type failure() :: {:indeterminate, term()} | {:rejected, term()}
    @type observation() :: {:error, term()} | {:ok, :absent | Jido.Cluster.HostProvider.Resource.t()}
  end

  public_api Jido.Cluster.HostProvider.Docker do
  end

  public_api Jido.Cluster.HostProvider.Release do
    @spec decide(map(), Jido.Cluster.HostProvider.observation(), map()) :: decision()
    @type decision() ::
            :released
            | {:adopt, Jido.Cluster.HostProvider.Resource.t()}
            | {:keep, atom()}
            | {:release, Jido.Cluster.HostProvider.Resource.t()}
  end

  public_api Jido.Cluster.HostProvider.Resource do
    @spec from_record(term()) :: {:error, :invalid_host_resource} | {:ok, t()}
    @spec new(Jido.Cluster.HostProvider.Step.t(), String.t(), String.t(), atom()) ::
            {:error, :invalid_host_resource} | {:ok, t()}
    @spec same?(t(), t()) :: boolean()
    @spec to_record(t()) :: map()
    @struct id: :required, incarnation: :required, state: :required, step: :required
    @type t() :: %Jido.Cluster.HostProvider.Resource{
            id: String.t(),
            incarnation: String.t(),
            state: :running | :starting | :stopped,
            step: Jido.Cluster.HostProvider.Step.t()
          }
  end

  public_api Jido.Cluster.HostProvider.Step do
    @spec from_record(term()) :: {:error, :invalid_host_step} | {:ok, t()}
    @spec new(map()) :: {:error, :invalid_host_step} | {:ok, t()}
    @spec to_record(t()) :: map()
    @struct host: :required,
            id: :required,
            namespace: :required,
            provider: :required,
            scope: :required
    @type t() :: %Jido.Cluster.HostProvider.Step{
            host: String.t(),
            id: String.t(),
            namespace: String.t(),
            provider: String.t(),
            scope: String.t()
          }
  end

  public_api Jido.Cluster.HostRuntime do
    @function child_spec: 1
    @function probe: 2
    @function reconcile: 5
    @function register: 4
    @function retire: 5
    @spec attach(keyword()) :: :ignore | {:error, term()}
    @spec confirm(GenServer.server(), pid(), term(), String.t(), pos_integer(), [map()]) ::
            :ok | {:error, term()}
    @spec name(atom()) :: atom()
    @spec probe(GenServer.server(), keyword(), timeout()) :: {:error, term()} | {:ok, map()}
    @spec reconcile(GenServer.server(), pid(), term(), String.t(), [term()], String.t()) ::
            :ok | {:error, term()}
    @spec register(GenServer.server(), pid(), term(), String.t(), String.t()) ::
            :ok | {:error, term()}
    @spec release(GenServer.server(), pid(), term(), String.t(), [term()], term()) ::
            :ok | {:error, term()}
    @spec retire(GenServer.server(), pid(), term(), String.t(), String.t(), String.t()) ::
            :ok | {:error, term()}
    @spec start_link(keyword()) :: GenServer.on_start()
    @spec status(GenServer.server()) :: map()
    @spec verify(GenServer.server(), pid(), term(), String.t(), [term()]) :: :ok | {:error, term()}
  end

  public_api Jido.Cluster.HostSession do
    @spec from_record(term()) :: {:error, :invalid_host_session} | {:ok, t()}
    @spec new(Jido.Cluster.HostProvider.Step.t(), :borrowed | :owned, String.t()) ::
            {:error, :invalid_host_session} | {:ok, t()}
    @spec to_record(t()) :: {:error, :invalid_host_session} | {:ok, map()}
    @spec validate(term()) :: :ok | {:error, :invalid_host_session}
    @struct attempted: :optional,
            desired: :optional,
            host_incarnation: :optional,
            operation: :required,
            ownership: :required,
            phase: :optional,
            reason: :optional,
            resource: :optional,
            step: :required
    @type t() :: %Jido.Cluster.HostSession{
            attempted: term(),
            desired: term(),
            host_incarnation: term(),
            operation: term(),
            ownership: term(),
            phase: term(),
            reason: term(),
            resource: term(),
            step: term()
          }
  end

  public_api Jido.Cluster.Instance do
    @function child_spec: 1
    @spec name(atom(), atom()) :: atom()
    @spec start_link(Jido.Cluster.Instance.Config.t()) :: Supervisor.on_start()
  end

  public_api Jido.Cluster.Instance.Config do
    @spec new(module(), keyword(), keyword()) :: {:error, term()} | {:ok, t()}
    @struct agent_persistence: :optional,
            federation: :optional,
            host_providers: :optional,
            hosts: :optional,
            jido: :optional,
            journal: :optional,
            mode: :optional,
            name: :optional,
            namespace: :optional,
            otp_app: :optional,
            pools: :optional,
            registry: :optional,
            scope: :optional,
            timeout: :optional
    @type t() :: %Jido.Cluster.Instance.Config{
            agent_persistence: term(),
            federation: term(),
            host_providers: term(),
            hosts: term(),
            jido: term(),
            journal: term(),
            mode: term(),
            name: term(),
            namespace: term(),
            otp_app: term(),
            pools: term(),
            registry: term(),
            scope: term(),
            timeout: term()
          }
  end

  public_api Jido.Cluster.Journal do
    @spec commit(t(), map()) :: {:error, term(), t()} | {:ok, t()}
    @spec limits() :: map()
    @spec open(term(), {String.t(), String.t()}) :: {:error, term()} | {:ok, t()}
    @spec reload(t()) :: {:error, term()} | {:ok, t()}
    @struct expected: :optional,
            key: :optional,
            record: :optional,
            revision: :optional,
            scope: :optional,
            status: :optional,
            store: :optional,
            write_id: :optional
    @type t() :: %Jido.Cluster.Journal{
            expected: term(),
            key: term(),
            record: term(),
            revision: term(),
            scope: term(),
            status: term(),
            store: term(),
            write_id: term()
          }
  end

  public_api Jido.Cluster.Journal.Definition do
    @spec decode(map(), Jido.Codec.Registry.t() | map()) ::
            {:error, term()} | {:ok, Jido.Topology.Instance.t()}
    @spec encode(Jido.Topology.Instance.t(), Jido.Codec.Registry.t() | map()) ::
            {:error, term()} | {:ok, map()}
  end

  public_api Jido.Cluster.Journal.Snapshot do
    @function encode: 2
    @spec decode(map(), map(), term()) :: {:error, term()} | {:ok, map()}
    @spec encode(map(), term(), :admission | :observation) :: {:error, term()} | {:ok, map()}
    @spec fingerprint(
            :acquire_host | :deploy | :drain | :enable_host | :release_host | :stop,
            term(),
            term()
          ) :: {:error, term()} | {:ok, binary()}
  end

  public_api Jido.Cluster.Placement do
    @function select: 2
    @spec locality(map(), node(), node()) :: :ok | {:error, :local_bus_requires_controller_node}
    @spec select(term(), [host()], [String.t()]) :: {:error, atom()} | {:ok, node()}
    @type host() :: %{node: node(), labels: [String.t()], available: boolean()}
  end

  public_api Jido.Cluster.Topology.Extension do
    @spec lower_topology(map(), [struct()]) :: {:error, Exception.t()} | {:ok, map(), [struct()]}
  end

  public_api Jido.Cluster.Topology.Extension.Channel do
    @struct __spark_metadata__: :optional, key: :optional, types: :optional
    @type t() :: %Jido.Cluster.Topology.Extension.Channel{
            __spark_metadata__: term(),
            key: String.t() | atom(),
            types: [String.t()]
          }
  end

  public_api Jido.Cluster.Topology.Extension.Subscription do
    @struct __spark_metadata__: :optional, agent: :optional, required: :optional, to: :optional
    @type t() :: %Jido.Cluster.Topology.Extension.Subscription{
            __spark_metadata__: term(),
            agent: String.t() | atom(),
            required: boolean(),
            to: String.t() | atom()
          }
  end

  public_api Jido.Cluster.Topology.Extension.Worker do
    @struct __spark_metadata__: :optional,
            definition: :optional,
            key: :optional,
            labels: :optional,
            module: :optional
    @type t() :: %Jido.Cluster.Topology.Extension.Worker{
            __spark_metadata__: term(),
            definition: Jido.Agent.definition() | nil,
            key: atom(),
            labels: [String.t()],
            module: module() | nil
          }
  end
end
