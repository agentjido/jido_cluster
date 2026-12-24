defmodule Jido.Cluster.Examples.Deployment.Worker do
  @moduledoc "Records one committed work count through the named deployment service."
  use Jido.Agent, name: "deployment_worker"

  agent do
    schema Zoi.object(%{count: Zoi.integer() |> Zoi.default(0)})
  end

  routes do
    signal_source "/examples/deployment/worker"

    route "examples.deployment.worker.work", as: :work do
      action _input, context: context do
        {:ok, %{context.agent_state | count: context.agent_state.count + 1}}
      end
    end
  end

  @doc "Builds the `work` command Signal for this example."
  @spec work_signal! :: Jido.Signal.t()
  def work_signal! do
    {:ok, signal} = work_signal(%{})
    signal
  end
end
