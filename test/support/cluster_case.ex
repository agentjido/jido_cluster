defmodule JidoCluster.Test.ClusterCase do
  @moduledoc false
  use ExUnit.CaseTemplate

  import JidoCluster.Test.Eventually

  using opts do
    tag = Keyword.get(opts, :tag, :peer)

    quote do
      @moduletag unquote(tag)
      @moduletag timeout: 60_000
      import JidoCluster.Test.Eventually
      import JidoCluster.Test.ClusterCase
    end
  end

  setup context do
    {_, 0} = System.cmd("epmd", ["-daemon"])
    count = Map.get(context, :cluster_nodes, 2)
    true = is_integer(count) and count in 1..8
    cookie = :crypto.strong_rand_bytes(24) |> Base.url_encode64(padding: false) |> String.to_charlist()

    peers =
      for _ <- 1..count, into: %{} do
        {:ok, peer, worker} =
          :peer.start(%{
            name: :peer.random_name(~c"jido_cluster_test"),
            host: ~c"127.0.0.1",
            longnames: true,
            connection: :standard_io,
            wait_boot: 15_000,
            args: [~c"+S", ~c"2", ~c"-setcookie", cookie, ~c"-kernel", ~c"inet_dist_use_interface", ~c"{127,0,0,1}"]
          })

        # Register cleanup before any application or code-path setup can fail.
        on_exit(fn -> stop_peer(peer) end)
        :ok = :peer.call(peer, :code, :add_paths, [:code.get_path()], 5_000)
        :ok = start_peer_cover(peer)
        {:ok, _} = :peer.call(peer, Application, :ensure_all_started, [:jido_cluster], 10_000)
        :ok = :peer.call(peer, JidoCluster.Test.Supervisor, :ensure_started, [])
        :ok = :peer.call(peer, :logger, :set_primary_config, [:level, :warning], 5_000)
        {worker, peer}
      end

    cluster = %{peers: peers, nodes: Enum.sort(Map.keys(peers))}

    for worker <- cluster.nodes, other <- cluster.nodes -- [worker] do
      assert cluster_call(cluster, worker, Node, :connect, [other])
    end

    eventually(
      fn ->
        Enum.all?(cluster.nodes, fn worker ->
          cluster_call(cluster, worker, Jido.Cluster, :connected_nodes, []) == cluster.nodes
        end)
      end,
      timeout: 5_000
    )

    {:ok, cluster: cluster}
  end

  # The controller map is read locally. Calls use separate peer channels rather
  # than one GenServer that serializes all nodes' requests.
  def cluster_call(cluster, worker, module, function, args, timeout \\ 15_000) do
    case Map.fetch(cluster.peers, worker) do
      {:ok, peer} ->
        :peer.call(peer, module, function, args, timeout)

      :error ->
        {transport, entry} = Map.fetch!(cluster.transports, worker)
        transport.call(entry, module, function, args, timeout)
    end
  end

  def start_nodes(cluster, count) do
    assert length(cluster.nodes) == count,
           "Use @tag cluster_nodes: #{count} to select this test's node count"

    cluster.nodes
  end

  def shared_table(cluster, n1, n2), do: shared_table(cluster, [n1, n2])

  def shared_table(cluster, [first | rest] = workers) do
    assert {:ok, _} = cluster_call(cluster, first, :mnesia, :change_config, [:extra_db_nodes, rest])
    table = :"cluster_records_#{System.unique_integer([:positive])}"

    assert {:atomic, :ok} =
             cluster_call(cluster, first, :mnesia, :create_table, [
               table,
               [attributes: [:key, :value], ram_copies: workers]
             ])

    for worker <- workers, do: assert(:ok = cluster_call(cluster, worker, :mnesia, :wait_for_tables, [[table], 5_000]))
    table
  end

  def stop_node(cluster, worker), do: stop_peer(Map.fetch!(cluster.peers, worker))

  # With `mix test --cover`, most runtime code runs on peers. Each peer
  # cover-compiles the measured modules before its applications start and
  # hands its counts to the parent before it stops.
  defp start_peer_cover(peer) do
    case cover_beams() do
      [] ->
        :ok

      beams ->
        {:ok, _} = :peer.call(peer, :cover, :start, [], 10_000)
        results = :peer.call(peer, :cover, :compile_beam, [beams], 120_000)
        [] = for {:error, _} = error <- results, do: error
        :ok
    end
  end

  # Peers measure runtime and example code only. Recompiling test helpers on
  # every peer would add minutes to the suite for code that runs on the parent.
  defp cover_beams do
    if Process.whereis(:cover_server) do
      roots = Enum.map(["lib", "examples"], &(File.cwd!() |> Path.join(&1) |> Kernel.<>("/")))

      for module <- :cover.modules(),
          source = to_string(module.module_info(:compile)[:source]),
          Enum.any?(roots, &String.starts_with?(source, &1)),
          beam = :code.where_is_file(~c"#{module}.beam"),
          beam != :non_existing,
          do: beam
    else
      []
    end
  end

  defp export_peer_cover(peer) do
    if Process.whereis(:cover_server) do
      file = Path.join(System.tmp_dir!(), "jido_cluster_cover_#{System.unique_integer([:positive])}.coverdata")

      try do
        if :peer.call(peer, :cover, :export, [String.to_charlist(file)], 30_000) == :ok,
          do: :ok = :cover.import(String.to_charlist(file))
      catch
        :exit, _reason -> :ok
      after
        File.rm(file)
      end
    end
  end

  defp stop_peer(peer) do
    ref = Process.monitor(peer)

    if Process.alive?(peer) do
      export_peer_cover(peer)
      :peer.stop(peer)
    end

    assert_receive {:DOWN, ^ref, :process, ^peer, _reason}, 5_000
    :ok
  end
end
