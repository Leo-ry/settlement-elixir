defmodule FinanceCoreTest do
  use ExUnit.Case
  doctest FinanceCore

  test "greets the world" do
    assert FinanceCore.hello() == :world
  end
end
