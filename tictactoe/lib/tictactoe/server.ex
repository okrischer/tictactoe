defmodule Tictactoe.Server do

  use GenServer
  @type t :: pid

  @spec start_link(String.t) :: {:ok, pid()}
  def start_link(mode) do
    GenServer.start_link(__MODULE__, mode)
  end

  @spec init(String.t) :: {:ok, Tictactoe.Game.t}
  def init(mode) do
    {:ok, Tictactoe.Game.new_game(mode)}
  end

  def handle_call({:make_move, move}, _from, state) do
    new_state = Tictactoe.Game.make_move(state, move)
    {:reply, new_state, new_state}
  end

  def handle_call({:get_state}, _from, state) do
    {:reply, state, state}
  end

end
