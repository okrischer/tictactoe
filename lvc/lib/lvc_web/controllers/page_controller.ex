defmodule LvcWeb.PageController do
  use LvcWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
