defmodule ComputerTest do
  use ExUnit.Case

  test "minimax returns correct score for winning player x" do
    score = Tictactoe.Computer.minimax([4,9,2], [1,3,5], 3, true)
    assert score == 7
  end

  test "minimax returns correct score for winning player o" do
    score = Tictactoe.Computer.minimax([9,2,8], [4,5,6], 6, false)
    assert score == -4
  end

  test "minimax returns correct score for draw" do
    score = Tictactoe.Computer.minimax([1,2,3,4,5], [6,7,8,9], 1, false)
    assert score == 0
  end

  test "find_best returns winning move for x" do
    move = Tictactoe.Computer.find_best([4,5], [8,9], true)
    assert move == 6
  end

  test "find_best returns winning move for o" do
    move = Tictactoe.Computer.find_best([4,3,6], [8,5], false)
    assert move == 2
  end

  test "find_best returns blocking move for o" do
    move = Tictactoe.Computer.find_best([4,5], [8], false)
    assert move == 6
  end

  test "find_best returns blocking move for x" do
    move = Tictactoe.Computer.find_best([4,5], [6,8], true)
    assert move == 1
  end

end
