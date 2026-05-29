defmodule Desperados.Plugs do
  @moduledoc """
  An example of a minimal Plug Pipeline without
  path routing and supporting both WebSocket and
  HTTP requests on the same path.
  """
  use Plug.Builder

  # the first plug analyze the request to see
  # if it's a websocket protocol upgrade.
  plug Desperados.Plugs.Websocket

  # the second plug check first if it's a 
  # websocket request, if not, it does nothing.
  plug Desperados.Endpoints.Websocket

  # the final plug assumes this is an HTTP
  # request and return HTTP response.
  plug Desperados.Endpoints.HTTP
end
