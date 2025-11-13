defmodule PingPong.Supervisor do
  use Supervisor

  def start_link(_) do
    Supervisor.start_link(__MODULE__, :ok, name: __MODULE__)
  end

  def init(:ok) do
    children = [
      PingPong.Pong,
      PingPong.Ping
    ]

    Supervisor.init(children, strategy: :one_for_all)
  end
end
