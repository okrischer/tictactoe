defmodule Client.RemoteTictactoe do

  @local :tictactoe@Mac
  # @remote :"tictactoe@pi1.fritz.box"

  def connect() do
    :rpc.call(@local, Tictactoe, :new_game, [])
  end
end
