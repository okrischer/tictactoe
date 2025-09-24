defmodule Client do

  def start() do
    Client.RemoteTictactoe.connect()
    |> Client.Player.start()
  end
end
