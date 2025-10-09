defmodule Tictactoe.Application do

  use Application
  @name GameStarter

  def start(_type, _args) do
    supervisor = [
      {DynamicSupervisor, strategy: :one_for_one, name: @name}
    ]
    Supervisor.start_link(supervisor, strategy: :one_for_one)
  end

  def start_game(mode) do
    DynamicSupervisor.start_child(@name, {Tictactoe.Server, mode})
  end

end
