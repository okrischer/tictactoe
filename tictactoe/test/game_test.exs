defmodule GameTest do
  use ExUnit.Case

  test "finished game returns unchanged" do
    game = %{
      player: "x",
      player_x: [],
      player_o: [],
      board: %{},
      game_state: :won_x
    }
    assert Game.make_move(game, 1) == game
    game = %{game | game_state: :won_o}
    assert Game.make_move(game, 2) == game
    game = %{game | game_state: :draw}
    assert Game.make_move(game, 3) == game
  end

  test "invalid move is rejected" do
    game = %{
      player: "x",
      player_x: [4, 5],
      player_o: [1, 6],
      board: %{},
      game_state: :running
    }
    upd_game = Game.make_move(game, 9)
    assert upd_game.game_state == :invalid

    upd_game = Game.make_move(game, 1)
    assert upd_game.game_state == :invalid

    upd_game = Game.make_move(game, 10)
    assert upd_game.game_state == :invalid
  end

  test "valid move changes player" do
    game = %{
      player: "x",
      player_x: [4, 5],
      player_o: [1, 6],
      board: %{},
      game_state: :running
    }
    # invalid
    upd_game = Game.make_move(game, 5)
    assert upd_game.player == "x"

    # invalid
    upd_game = Game.make_move(game, 9)
    assert upd_game.player == "x"

    # valid
    upd_game = Game.make_move(game, 4)
    assert upd_game.player == "o"

    # valid
    upd_game = Game.make_move(game, 7)
    assert upd_game.player == "o"
  end

  test "draw is detected" do
    game = %{
      player: "o",
      player_x: [1, 2, 3, 4],
      player_o: [6, 7, 8, 9],
      board: %{},
      game_state: :running
    }
    upd_game = Game.make_move(game, 5)
    assert upd_game.game_state == :draw
    unchanged_game = Game.make_move(upd_game, 17)
    assert unchanged_game.game_state == :draw
  end

  test "win is detected" do
    game = %{
      player: "o",
      player_x: [5],
      player_o: [4],
      board: %{},
      game_state: :running
    }
    upd_game = Game.make_move(game, 3)
    assert upd_game.game_state == :running
    upd_game = Game.make_move(upd_game, 4)
    assert upd_game.game_state == :running
    upd_game = Game.make_move(upd_game, 7)
    assert upd_game.game_state == :won_x

    game = %{
      player: "o",
      player_x: [4, 5],
      player_o: [],
      board: %{},
      game_state: :running
    }
    upd_game = Game.make_move(game, 9)
    assert upd_game.game_state == :won_x

    game = %{
      player: "o",
      player_x: [4, 5, 1],
      player_o: [],
      board: %{},
      game_state: :running
    }
    upd_game = Game.make_move(game, 2)
    assert upd_game.game_state == :won_x

    game = %{
      player: "x",
      player_x: [],
      player_o: [4, 5, 1, 8],
      board: %{},
      game_state: :running
    }
    upd_game = Game.make_move(game, 3)
    assert upd_game.game_state == :won_o
  end
end
