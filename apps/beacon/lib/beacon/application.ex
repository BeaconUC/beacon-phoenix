defmodule Beacon.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      Beacon.Repo,
      {DNSCluster, query: Application.get_env(:beacon, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Beacon.PubSub}
      # Start a worker by calling: Beacon.Worker.start_link(arg)
      # {Beacon.Worker, arg}
    ]

    Supervisor.start_link(children, strategy: :one_for_one, name: Beacon.Supervisor)
  end
end
