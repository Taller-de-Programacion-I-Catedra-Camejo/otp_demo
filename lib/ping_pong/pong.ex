defmodule PingPong.Pong do
  use GenServer

  @spec start_link(any()) :: :ignore | {:error, any()} | {:ok, pid()}
  def start_link(_), do: GenServer.start_link(__MODULE__, %{}, name: __MODULE__)

  def init(state) do
    IO.puts("Iniciando pong... #{inspect(self())}")
    {:ok, state}
  end

  def handle_info({:ping, from}, state) do
    delay = Enum.random(1000..5000)
    IO.puts("[pong] Recibido ping. Enviando pong en #{delay} ms")
    Process.send_after(from, :pong, delay)
    {:noreply, state}
  end
end
