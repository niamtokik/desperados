defmodule Desperados.Endpoints.Websocket do
  @behaviour Plug
  require Logger

  def init(args) do
    state = %{count: 0}
    {:ok, state}
  end

  def call(conn = %Plug.Conn{assigns: %{websocket: true}}, _opts) do
    conn
    |> WebSockAdapter.upgrade(__MODULE__, %{}, timeout: 60_000)
    |> Plug.Conn.halt()
  end
  def call(conn, _opts), do: IO.inspect(conn)

  def handle_in(event = {"ping\n", [opcode: opcode]}, state) do
    {:reply, :ok, "pong\n",
      state 
      |> Map.update(:count, 0, fn value ->
        value+1
      end)
    }
  end
  def handle_in(event, state) do
    Logger.debug("#{inspect event}")
    {:ok, state}
  end
end
