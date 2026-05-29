defmodule Desperados.Endpoints.HTTP do
  @moduledoc """
  An HTTP endpoint returning 404 code by default.
  """
  @behaviour Plug
  import Plug.Conn

  def init(_opts), do: {:ok, %{}}

  def call(conn, _state) do
    conn
    |> send_resp(404, "not found")
  end
end
