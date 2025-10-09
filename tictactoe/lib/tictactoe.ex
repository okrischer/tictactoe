defmodule Tictactoe do

  @opaque server :: Tictactoe.Server.t
  @type state :: Tictactoe.Game.t

  @spec new_game(String.t) :: server
  def new_game(mode) do
    {:ok, pid} = Tictactoe.Application.start_game(mode)
    pid
  end

  @spec make_move(server, integer) :: state
  def make_move(server, move) do
    GenServer.call(server, {:make_move, move})
  end

  @spec get_state(server) :: state
  def get_state(server) do
    GenServer.call(server, {:get_state})
  end

end
