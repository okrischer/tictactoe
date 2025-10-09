defmodule GameTest do
  use ExUnit.Case

  test "gameplay works" do
    server = Tictactoe.new_game("training")
    state = Tictactoe.make_move(server, 1)
    assert state ==
      %{
        board: %{1 => "x"},
        game_state: :running,
        player: "x",
        player_x: [4],
        player_o: [],
        mode: "training"
    }

    state = Tictactoe.make_move(server, 1)
    assert state ==
      %{
        board: %{1 => "x"},
        game_state: :invalid,
        player: "x",
        player_x: [4],
        player_o: [],
        mode: "training"
      }

    state = Tictactoe.make_move(server, 11)
    assert state ==
      %{
        board: %{1 => "x"},
        game_state: :invalid,
        player: "x",
        player_x: [4],
        player_o: [],
        mode: "training"

      }

    state = Tictactoe.make_move(server, 2)
    assert state ==
      %{
        board: %{1 => "x", 2 => "o"},
        game_state: :running,
        player: "o",
        player_x: [4],
        player_o: [9],
        mode: "training"
      }

    state = Tictactoe.make_move(server, 3)
    assert state.game_state == :running

    state = Tictactoe.make_move(server, 4)
    assert state.game_state == :running

    state = Tictactoe.make_move(server, 5)
    assert state.game_state == :running

    state = Tictactoe.make_move(server, 6)
    assert state.game_state == :running

    state = Tictactoe.make_move(server, 7)
    assert state ==
      %{
        game_state: :won_x,
        player: "x",
        player_x: [8, 5, 2, 4],
        player_o: [7, 3, 9],
        board: %{1 => "x", 2 => "o", 3 => "x", 4 => "o", 5 => "x", 6 => "o", 7 => "x"},
        mode: "training"
      }
  end

end
