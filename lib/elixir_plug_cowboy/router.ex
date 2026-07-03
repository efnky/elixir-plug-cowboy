defmodule ElixirPlugCowboy.Router do
  use Plug.Router

  plug(:match)
  plug(:dispatch)

  get "/" do
    send_resp(conn, 200, "elixir-plug-cowboy (Plug/Cowboy, Phoenix yok, generic HTTP)")
  end

  match _ do
    send_resp(conn, 404, "not found")
  end
end
