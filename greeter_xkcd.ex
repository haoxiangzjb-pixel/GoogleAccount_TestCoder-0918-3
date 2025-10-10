defmodule Greeter do
  @moduledoc """
  A simple greeter module.
  """

  @doc """
  Generates a greeting message.

  ## Parameters

  - name: The name of the person to greet (string).

  ## Examples

      iex> Greeter.hello("World")
      "Hello, World!"

  """
  def hello(name) do
    "Hello, #{name}!"
  end
end
