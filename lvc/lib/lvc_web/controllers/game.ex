defmodule LvcWeb.Game do

  use LvcWeb, :live_view
  import LvcWeb.Game.Gui

  def mount(_params, _session, socket) do
    game = Tictactoe.new_game("training")
    state = Tictactoe.get_state(game)
    socket = socket |> assign(%{game: game, state: state})
    {:ok, socket}
  end

  def handle_event("make_move", %{"move" => move}, socket) do
    move = String.to_integer(move)
    state = Tictactoe.make_move(socket.assigns.game, move)
    {:noreply, assign(socket, :state, state)}
  end

  def handle_event("new_game", %{"mode" => mode}, socket) do
    game = Tictactoe.new_game(mode)
    state = Tictactoe.get_state(game)
    socket = socket |> assign(%{game: game, state: state})
    {:reply, state, socket}
  end

  def render(assigns) do
    ~H"""
    <div class="flex justify-center">
      <div class="grid grid-cols-2 gap-4">
        <div>
          <.show_selector mode={@state.mode} computer={@state.player} game_state={@state.game_state}/>
        </div>
        <div class="justify-self-center">
          <.show_game board={@state.board}/>
        </div>
        <div class="col-span-2">
          <.show_message game_state={@state.game_state}/>
        </div>
      </div>
    </div>
    """
  end
end
