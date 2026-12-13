defmodule Jido.Cluster.ManagerTest do
  use ExUnit.Case, async: false
  alias Jido.Cluster.{InstanceManager, Topology}
  alias Jido.Cluster.Test.Guest
  import JidoCluster.Test.Eventually, only: [eventually: 1]
  @instance __MODULE__.Park
  @moduletag :tmp_dir

  setup c do
    cookie = :crypto.strong_rand_bytes(24) |> Base.url_encode64(padding: false) |> String.to_charlist()
    {a, na} = boot(cookie)
    {b, nb} = boot(cookie)
    assert true = call(a, Node, :connect, [nb])

    key =
      Enum.find_value(1..100, fn id ->
        key = "ticket-#{id}"
        if Topology.owner_node("park", key, [na, nb]) == nb, do: key
      end)

    opts = [
      name: @instance,
      namespace: "park",
      keys: [key],
      members: [na, nb],
      store: {Jido.Persistence.File, path: c.tmp_dir}
    ]

    opts = if c[:automatic], do: Keyword.put(opts, :failover, :automatic), else: opts
    assert {:ok, manager} = call(a, Supervisor, :start_child, [Jido.Supervisor, {InstanceManager, opts}])
    options = call(a, InstanceManager, :options, [manager])
    for peer <- [a, b], do: assert({:ok, _} = call(peer, Supervisor, :start_child, [Jido.Supervisor, {Jido, options}]))
    assert ^nb = call(a, InstanceManager, :owner_node, [manager, key])
    assert {:ok, address} = call(a, InstanceManager, :create, [manager, key, Guest])
    signal = Jido.Signal.new!("park.visit", %{}, source: "/gate")
    assert {:ok, %{status: :committed, agent_revision: 1}} = call(a, InstanceManager, :call, [manager, key, signal])
    assert {:ok, old} = call(b, Jido, :resolve_agent, [@instance, address])
    %{a: a, b: b, na: na, manager: manager, key: key, address: address, old: old, signal: signal}
  end

  # covers: jido_cluster.package.v3_placement
  test "v3 routes by key across two real nodes and recovers a displaced guest",
       %{a: a, b: b, na: na, manager: manager, key: key, address: address, old: old, signal: signal} do
    assert {:ok, [^key]} = call(a, InstanceManager, :reconfigure, [manager, 1, [na]])
    refute call(b, Process, :alive?, [old])
    assert {:error, :conflict} = call(a, InstanceManager, :reconfigure, [manager, 1, [na]])
    assert {:ok, 2, [^na]} = call(a, InstanceManager, :topology, [manager])
    opts = [turn_id: signal.id, result_handoff: true]

    assert {:ok, %{status: :committed, agent_revision: 2} = result} =
             call(b, InstanceManager, :call, [manager, key, signal, opts])

    assert {:ok, ^result} = call(b, Jido, :turn_result, [@instance, address, signal.id])
    assert {:ok, new} = call(a, Jido, :resolve_agent, [@instance, address])
    assert call(a, Jido.AgentServer, :snapshot, [new]).agent.state.visits == 2
    assert {:error, :not_found} = call(a, InstanceManager, :owner_node, [manager, "missing"])
  end

  # covers: jido_cluster.package.v3_failover
  @tag :automatic
  test "an unplanned owner loss preserves the keyed guest on the manager node", c do
    :ok = :peer.cast(c.b, :erlang, :halt, [0])
    eventually(fn -> call(c.a, InstanceManager, :topology, [c.manager]) == {:ok, 2, [c.na]} end)

    assert {:error, :evicted_member} =
             call(c.a, InstanceManager, :reconfigure, [c.manager, 2, [c.na, node(c.old)]])

    assert call(c.a, InstanceManager, :owner_node, [c.manager, c.key]) == c.na
    signal = Jido.Signal.new!("park.visit", %{}, source: "/second-gate")

    assert {:ok, %{status: :committed, agent_revision: 2}} =
             call(c.a, InstanceManager, :call, [c.manager, c.key, signal])

    assert {:ok, new} = call(c.a, Jido, :resolve_agent, [@instance, c.address])
    assert call(c.a, Jido.AgentServer, :snapshot, [new]).agent.state.visits == 2
  end

  defp boot(cookie) do
    {:ok, peer, host} =
      :peer.start(%{
        name: :peer.random_name(),
        host: ~c"127.0.0.1",
        longnames: true,
        connection: :standard_io,
        args: [~c"+S", ~c"2", ~c"-setcookie", cookie, ~c"-kernel", ~c"inet_dist_use_interface", ~c"{127,0,0,1}"]
      })

    on_exit(fn -> if Process.alive?(peer), do: :peer.stop(peer) end)
    :ok = call(peer, :code, :add_paths, [:code.get_path()])
    {:ok, _} = call(peer, Application, :ensure_all_started, [:jido_cluster])
    [_ | _] = call(peer, Code, :require_file, [Path.expand("../../../support/guest.ex", __DIR__)])
    {peer, host}
  end

  defp call(peer, module, fun, args), do: :peer.call(peer, module, fun, args, 20_000)
end
