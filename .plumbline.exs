# `mix test.peer` is a required CI gate on this branch. Include the `:peer`
# node tests in the shared ExUnit run and require every one of them to pass.
# Living examples (`:example`) are required by the Jido lesson check.
[:jido, :jido_llm, {:test_suite, peer: [tag: :peer, include: [:peer], min: 1]}]
