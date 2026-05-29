defmodule Desperados.Endpoints.HTTP do
  @behaviour Plug
  import Plug.Conn
  require Logger

  def init(_args), do: {:ok, %{}}

  def call(conn, state) do
    conn
    |> send_resp(404, "not found")
  end
end
