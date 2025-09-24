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
    if new_state.game_state in [:won_x, :won_o, :draw] do
      {:stop, :normal, new_state, new_state}
    else
      {:reply, new_state, new_state}
    end
  end

  def handle_call({:get_state}, _from, state) do
    {:reply, state, state}
  end

  def terminate(:normal, _state) do
    IO.puts("Closing game server")
    :ok
  end


end
