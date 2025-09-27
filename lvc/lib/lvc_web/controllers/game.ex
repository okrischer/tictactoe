defmodule LvcWeb.Game do

  use LvcWeb, :live_view
  import LvcWeb.Game.Functions

  def mount(_params, _session, socket) do
    game = Tictactoe.new_game()
    state = Tictactoe.get_state(game)
    socket = socket |> assign(%{game: game, state: state})
    {:ok, socket}
  end

  def handle_event("make_move", %{"move" => move}, socket) do
    move = String.to_integer(move)
    state = Tictactoe.make_move(socket.assigns.game, move)
    {:noreply, assign(socket, :state, state)}
  end

  def render(assigns) do
    ~H"""
    <span class="text-xl font-bold">Tic-Tac-Toe</span>

    <div class="hero bg-base-200 max-h-fit max-w-fit">
      <div class="hero-content">
        <div class="grid grid-cols-3 gap-0">
          <%= for n <- 1..9 do %>
            <div>
              <button class="btn btn-square"
              phx-click="make_move"
              phx-value-move={n}>
                <.show_board board={@state.board} key={n}/>
              </button>
            </div>
          <% end %>
        </div>
      </div>
    </div>

    <.show_message game_state={@state.game_state}/>
    """
  end
end
