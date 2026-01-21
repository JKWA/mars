defmodule MarsWeb.PageController do
  use MarsWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
