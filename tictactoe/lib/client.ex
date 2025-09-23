defmodule Client do

  def start() do
    game = Game.new_game()
    print_initial()
    interact(game)
  end

  defp print_initial() do
    IO.puts("\nWelcome to Tic Tac Toe!")
    IO.puts("Make your move by choosing one of these digits:\n")
    board = """
    1 | 2 | 3
    4 | 5 | 6
    7 | 8 | 9
    """
    IO.puts(board)
    IO.puts("Here's your game:")
  end

  defp print_board(game) do
    bm = game.board
    board = """

    #{Map.get(bm, 1, " ")} | #{Map.get(bm, 2, " ")} | #{Map.get(bm, 3, " ")}
    #{Map.get(bm, 4, " ")} | #{Map.get(bm, 5, " ")} | #{Map.get(bm, 6, " ")}
    #{Map.get(bm, 7, " ")} | #{Map.get(bm, 8, " ")} | #{Map.get(bm, 9, " ")}
    """
    IO.puts(board)
  end

  defp interact(game = %{game_state: :won_x}) do
    print_board(game)
    IO.puts("Player 'x' wins!")
  end

  defp interact(game = %{game_state: :won_o}) do
    print_board(game)
    IO.puts("Player 'o' wins!")
  end

  defp interact(game = %{game_state: :draw}) do
    print_board(game)
    IO.puts("It's a draw!")
  end

  defp interact(game = %{game_state: :invalid}) do
    print_board(game)
    IO.puts("That's not a valid move. Try again!")
    game = Game.make_move(game, get_move())
    interact(game)
  end

  defp interact(game = %{game_state: :running}) do
    print_board(game)
    game = Game.make_move(game, get_move())
    interact(game)
  end

  defp get_move() do
    move = IO.gets("Next move: ") |> String.trim()
    case Integer.parse(move) do
      {m, _} -> m
      :error ->
        IO.puts("That's not a valid input. Try again!")
        get_move()
    end
  end

end
