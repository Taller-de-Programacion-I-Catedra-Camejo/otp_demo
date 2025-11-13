defmodule PingPong.Ping do
  use GenServer

  @timeout 4000

  @spec start_link(any()) :: :ignore | {:error, any()} | {:ok, pid()}
  def start_link(_), do: GenServer.start_link(__MODULE__, %{}, name: __MODULE__)

  def init(state) do
    send(self(), :start)
    {:ok, state, @timeout}
  end

  def handle_info(:start, state) do
    IO.puts("[ping] Iniciando ping... #{inspect(self())}")
    send(PingPong.Pong, {:ping, self()})
    {:noreply, state, @timeout}
  end

  def handle_info(:pong, state) do
    IO.puts("[ping] Pong recibido a tiempo.")
    Process.send_after(self(), :start, 1000)
    {:noreply, state, @timeout}
  end

  def handle_info(:timeout, _state) do
    IO.puts("[ping] ¡No se recibió pong a tiempo! Crasheando...")
    raise "timeout esperando pong"
  end

  def terminate(reason, _state) do
    IO.puts("[ping] Reiniciado por supervisor. Razón: #{inspect(reason)}")
    :ok
  end
end
