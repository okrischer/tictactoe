defmodule GameTest do
  use ExUnit.Case

  test "gameplay works" do
    game = Game.new_game
    assert game == %{
      board: %{},
      game_state: :running,
      player: " ",
      player_x: [],
      player_o: []
    }

    game = Game.make_move(game, 1)
    assert game ==
      %{
        board: %{1 => "x"},
        game_state: :running,
        player: "x",
        player_x: [4],
        player_o: []
    }

    game = Game.make_move(game, 1)
    assert game ==
      %{
        board: %{1 => "x"},
        game_state: :invalid,
        player: "x",
        player_x: [4],
        player_o: []
      }

    game = Game.make_move(game, 11)
    assert game ==
      %{
        board: %{1 => "x"},
        game_state: :invalid,
        player: "x",
        player_x: [4],
        player_o: []
      }

    game = Game.make_move(game, 2)
    assert game ==
      %{
        board: %{1 => "x", 2 => "o"},
        game_state: :running,
        player: "o",
        player_x: [4],
        player_o: [9]
      }

    game = %{
      board: %{1 => "x", 2 => "o", 3 => "x", 4 => "o", 5 => "x", 6 => "o"},
      game_state: :running,
      player: "o",
      player_x: [5, 2, 4],
      player_o: [7, 3, 9]
    }

    game = Game.make_move(game, 7)
    assert game ==
      %{
        board: %{1 => "x", 2 => "o", 3 => "x", 4 => "o", 5 => "x", 6 => "o", 7 => "x"},
        game_state: :won_x,
        player: "x",
        player_x: [8, 5, 2, 4],
        player_o: [7, 3, 9]
    }
  end
end
