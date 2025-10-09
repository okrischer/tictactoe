defmodule Tictactoe.Computer do

  alias Tictactoe.Game

  @type game :: Game.t

  @win 10

  @magic_square  [4, 9, 2,
                  3, 5, 7,
                  8, 1, 6]

  @spec make_move(game) :: game
  def make_move(game) do
    maximize = game.player == "o"
    best_move = find_best(game.player_x,
                          game.player_o,
                          maximize
    )
    move = Enum.find_index(@magic_square, &(&1 == best_move)) + 1
    Game.accept_move(game, move, true)
  end

  ##################### helper functions #######################

  @spec find_best([integer], [integer], boolean) :: integer
  def find_best(x, o, maximize = true) do
    moves = Enum.filter(@magic_square, &(!Enum.member?(x ++ o, &1)))
    scores = for m <- moves, do: minimax([m|x], o, 0, not maximize)
    {_, best_move} = Enum.zip(scores, moves) |> Enum.max()
    best_move
  end

  def find_best(x, o, maximize = false) do
    moves = Enum.filter(@magic_square, &(!Enum.member?(x ++ o, &1)))
    scores = for m <- moves, do: minimax(x, [m|o], 0, not maximize)
    {_, best_move} = Enum.zip(scores, moves) |> Enum.min()
    best_move
  end

  @spec minimax([integer], [integer], integer, boolean) :: integer
  def minimax(x, o, depth, maximize = true) do
    cond do
      Game.player_wins?(x)  ->  @win - depth
      Game.player_wins?(o)  -> -@win + depth
      Game.is_draw?(x, o)   ->  0
      true ->
        moves = Enum.filter(@magic_square, &(!Enum.member?(x ++ o, &1)))
        scores = for m <- moves, do: minimax([m|x], o, depth + 1, not maximize)
        Enum.max(scores)
    end
  end

  def minimax(x, o, depth, maximize = false) do
    cond do
      Game.player_wins?(x)  ->  @win - depth
      Game.player_wins?(o)  -> -@win + depth
      Game.is_draw?(x, o)   ->  0
      true ->
        moves = Enum.filter(@magic_square, &(!Enum.member?(x ++ o, &1)))
        scores = for m <- moves, do: minimax(x, [m|o], depth + 1, not maximize)
        Enum.min(scores)
    end
  end

end
