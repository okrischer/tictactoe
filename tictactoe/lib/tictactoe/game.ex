defmodule Tictactoe.Game do

  alias Tictactoe.Computer

  @magic_square  [4, 9, 2,
                  3, 5, 7,
                  8, 1, 6]

  @type game_state :: :running | :invalid | :won_x | :won_o | :draw

  @type t :: %{
      mode: String.t,
      player: String.t,
      player_x: [integer],
      player_o: [integer],
      board: %{integer => String.t},
      game_state: game_state
    }

  @spec new_game(String.t) :: t
  def new_game(mode) do
    game = %{
        mode: mode,
        player: "o",
        player_x: [],
        player_o: [],
        board: %{},
        game_state: :running
    }
    case mode do
      "training" -> game
      "computer" ->
        player = Enum.random(["x", "o"])
        if player == "x" do
          Computer.first_move(game)
        else
          game
        end
    end
  end

  @spec make_move(t, integer) :: t
  def make_move(game = %{game_state: state}, _move)
  when state in [:won_x, :won_o, :draw], do: game

  def make_move(game, move) do
    valid = (move in 1..9) && (not Map.has_key?(game.board, move))
    game = accept_move(game, move, valid)
    case game.mode do
      "training" -> game
      "computer" -> computer_move(game)
    end
  end

  @spec accept_move(t, integer, boolean) :: t
  def accept_move(game, move, _valid = true) do
    magic = Enum.at(@magic_square, move-1)
    next_player = if game.player == "x", do: "o", else: "x"
    new_board = Map.put(game.board, move, next_player)
    evaluate_move(%{game | player: next_player, board: new_board}, magic)
  end

  def accept_move(game, _move, _invalid) do
    %{game | game_state: :invalid}
  end

  ################### helper functions ####################

  defp computer_move(game = %{game_state: state})
  when state != :running, do: game

  defp computer_move(game) do
    Computer.make_move(game)
  end

  defp evaluate_move(game = %{player: "x"}, move) do
    moves = [move | game.player_x]
    game = %{game | player_x: moves}
    %{game | game_state: new_state(game, moves, :won_x)}
  end

  defp evaluate_move(game, move) do
    moves = [move | game.player_o]
    game = %{game | player_o: moves}
    %{game | game_state: new_state(game, moves, :won_o)}
  end

  defp new_state(game, moves, winner) do
    cond do
      player_wins?(moves) -> winner
      is_draw?(game.player_x, game.player_o) -> :draw
      true -> :running
    end
  end

  @spec is_draw?([integer], [integer]) :: boolean()
  def is_draw?(x, o) do
    length(x ++ o) >= 9
  end

  @spec player_wins?([integer]) :: boolean
  def player_wins?(moves) do
    n = length(moves)
    cond do
      n < 3 -> false
      n == 3 && Enum.sum(moves) == 15 -> true
      n == 3 -> false
      n > 3 ->
        scores = combinations(3, moves) |> Enum.map(&Enum.sum/1)
        Enum.any?(scores, &(&1 == 15))
    end
  end

  defp combinations(0, _), do: [[]]
  defp combinations(_, []), do: []
  defp combinations(k, [h|t]) do
    (for l <- combinations(k-1, t), do: [h|l]) ++ combinations(k, t)
  end

end
