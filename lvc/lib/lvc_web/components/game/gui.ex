defmodule LvcWeb.Game.Gui do

  use LvcWeb, :html

  defp color(board, key) do
    player = Map.get(board, key, "?")
    case player do
      "x" -> "text-red-500"
      "o" -> "text-blue-500"
      "?" -> "text-transparent"
    end
  end

  def show_selector(assigns) do
    ~H"""
        <div class="card bg-base-100 max-h-fit shadow-xl">
          <div class="card-body">
            <span class="text-center text-lg font-bold">Tic-Tac-Toe</span>
            <button class="btn btn-primary"
              phx-click="new_game"
              phx-value-mode="computer">
              Player vs. Computer
            </button>
            <%= if @mode == "computer" do %>
              <%= if @computer == "x" && @game_state not in [:draw, :won_x, :won_o] do %>
                  <span class="text-center text-red-500 font-bold">
                    Computer plays x.
                  </span>
              <% end %>
              <%= if @computer == "o" && @game_state not in [:draw, :won_x, :won_o] do %>
                  <span class="text-center text-blue-500 font-bold">
                    Computer plays o.
                  </span>
              <% end %>
              <%= if @game_state in [:draw, :won_x, :won_o] do %>
                  <span class="text-center font-bold">
                    Game over!
                  </span>
              <% end %>
            <% end %>
            <%= if @mode == "training" do %>
                  <span class="text-center">
                    You are in practice mode.
                  </span>
            <% end %>
          </div>
        </div>
    """
  end

  def show_game(assigns) do
    ~H"""
    <div class="hero bg-base-200 max-h-fit max-w-fit shadow-xl">
      <div class="hero-content">
        <div class="grid grid-cols-3 gap-0">
          <%= for n <- 1..9 do %>
            <div>
              <button class="btn btn-square"
              phx-click="make_move"
              phx-value-move={n}>
                <span class={color(@board, n)}>
                {Map.get(@board, n, "?")}
                </span>
              </button>
            </div>
          <% end %>
        </div>
      </div>
    </div>
    """
  end

  def show_message(assigns) do
    ~H"""
    <%= if @game_state == :invalid do %>
    <div role="alert" class="alert alert-error">
      <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 shrink-0 stroke-current" fill="none" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M10 14l2-2m0 0l2-2m-2 2l-2-2m2 2l2 2m7-2a9 9 0 11-18 0 9 9 0 0118 0z" />
      </svg>
      <span>Invalid move! Try again...</span>
    </div>
    <% end %>

    <%= if @game_state == :draw do %>
    <div role="alert" class="alert alert-info">
      <svg xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24" class="h-6 w-6 shrink-0 stroke-current">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 16h-1v-4h-1m1-4h.01M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path>
      </svg>
      <span>It's a draw!</span>
      <div>
        <button class="btn btn-sm btn-primary"
        phx-click="new_game"
        phx-value-mode="training">
          practice
        </button>
      </div>
    </div>
    <% end %>

    <%= if @game_state == :won_x do %>
    <div role="alert" class="alert alert-success">
      <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 shrink-0 stroke-red-500" fill="none" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
      </svg>
      <span class="text-red-500 font-bold">Player x wins!</span>
      <div>
        <button class="btn btn-sm btn-primary"
        phx-click="new_game"
        phx-value-mode="training">
          practice
        </button>
      </div>
    </div>
    <% end %>

    <%= if @game_state == :won_o do %>
    <div role="alert" class="alert alert-success">
      <svg xmlns="http://www.w3.org/2000/svg" class="h-6 w-6 shrink-0 stroke-blue-500" fill="none" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z" />
      </svg>
      <span class="text-blue-500 font-bold">Player o wins!</span>
      <div>
        <button class="btn btn-sm btn-primary"
        phx-click="new_game"
        phx-value-mode="training">
          practice
        </button>
      </div>
    </div>
    <% end %>
    """
  end

end
