defmodule LvcWeb.Game.Functions do

  use LvcWeb, :html

  @states %{
    running: "Make yor move...",
    invalid: "Invalid move!",
    won_x: "Player x wins!",
    won_o: "Player o wins!",
    draw: "It's a draw!"
  }

  defp message(state) do
    @states[state]
  end

  defp color(board, key) do
    player = Map.get(board, key, "?")
    case player do
      "x" -> "text-red-500"
      "o" -> "text-blue-500"
      "?" -> "text-transparent"
    end
  end

  def show_message(assigns) do
    ~H"""
    <span>{message(@game_state)}</span>
    """
  end

  def show_board(assigns) do
    ~H"""
    <span class={color(@board, @key)}>{Map.get(@board, @key, "?")}</span>
    """
  end

end
