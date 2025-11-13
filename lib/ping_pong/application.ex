defmodule PingPong.Application do
  use Application

  @spec start(any(), any()) :: :ignore | {:error, any()} | {:ok, pid()}
  def start(_type, _args) do
    PingPong.Supervisor.start_link([])
  end
end
