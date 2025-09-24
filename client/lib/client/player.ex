defmodule Client.Player do

  def start(server) do
    game = Tictactoe.get_state(server)
    print_initial()
    interact(server, game)
  end

  defp print_initial() do
    IO.puts("\nWelcome to Tic Tac Toe!")
    IO.puts("Make your move by choosing one of these digits:\n")
    board = """
    ---------
    1 | 2 | 3
    4 | 5 | 6
    7 | 8 | 9
    ---------
    """
    IO.puts(board)
    IO.puts("Here's your game:")
  end

  defp print_board(b) do
    IO.puts("\n---------")
    for r <- 0..2 do
      IO.puts(
        "#{Map.get(b, 3*r+1, " ")} | #{Map.get(b, 3*r+2, " ")} | #{Map.get(b, 3*r+3, " ")}"
      )
    end
    IO.puts("---------\n")
  end

  defp interact(_, game = %{game_state: :won_x}) do
    print_board(game.board)
    IO.puts("Player 'x' wins!")
  end

  defp interact(_, game = %{game_state: :won_o}) do
    print_board(game.board)
    IO.puts("Player 'o' wins!")
  end

  defp interact(_, game = %{game_state: :draw}) do
    print_board(game.board)
    IO.puts("It's a draw!")
  end

  defp interact(server, game = %{game_state: :invalid}) do
    print_board(game.board)
    IO.puts("That's not a valid move. Try again!")
    game = Tictactoe.make_move(server, get_move())
    interact(server, game)
  end

  defp interact(server, game = %{game_state: :running}) do
    print_board(game.board)
    game = Tictactoe.make_move(server, get_move())
    interact(server, game)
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
