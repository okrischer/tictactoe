defmodule Tictactoe.Server do

  use GenServer
  @type t :: pid

  def start_link(_) do
    GenServer.start_link(__MODULE__, nil)
  end

  @spec init(any) :: {:ok, Tictactoe.Game.t}
  def init(_) do
    {:ok, Tictactoe.Game.new_game()}
  end

  def handle_call({:make_move, move}, _from, state) do
    new_state = Tictactoe.Game.make_move(state, move)
    {:reply, new_state, new_state}
  end

  def handle_call({:get_state}, _from, state) do
    {:reply, state, state}
  end

end
