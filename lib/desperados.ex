defmodule Desperados do
  @moduledoc """
  Documentation for `Desperados`.
  """

  def start_link do
    Bandit.start_link([
      {:plug, Desperados.Plugs},
      {:scheme, :http},
      {:port, 8082},
      {:ip, :any},
      {:startup_log, :debug}
    ])
  end
end
