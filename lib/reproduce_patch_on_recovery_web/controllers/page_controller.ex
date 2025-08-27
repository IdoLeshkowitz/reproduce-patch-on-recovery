defmodule ReproducePatchOnRecoveryWeb.PageController do
  use ReproducePatchOnRecoveryWeb, :controller

  def home(conn, _params) do
    render(conn, :home)
  end
end
