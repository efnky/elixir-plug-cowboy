defmodule ElixirPlugCowboyTest do
  use ExUnit.Case
  doctest ElixirPlugCowboy

  test "greets the world" do
    assert ElixirPlugCowboy.hello() == :world
  end
end
