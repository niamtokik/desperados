defmodule Desperados.InspectPlug do
  @moduledoc """
  A really simple Plug printing the connection
  to stdout.
  """
  @behaviour Plug

  def init(_args), do: {:ok, %{}}

  def call(conn, _state) do
    IO.inspect(conn)
  end
end
