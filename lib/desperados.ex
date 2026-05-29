defmodule Desperados do
  @moduledoc """
  Documentation for `Desperados`.
  """

  @doc """
  Starts Bandit with default options.
  """
  def start_link do
    start_link([
      {:plug, Desperados.Plugs},
      {:scheme, :http},
      {:port, 8082},
      {:ip, :any},
      {:startup_log, :debug}
    ])
  end

  @doc """
  Wrapper around `Bandit.start_link/1`
  """
  def start_link(opts) do
    Bandit.start_link(opts)
  end

end
