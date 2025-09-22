defmodule Greeter do
  @moduledoc """
  A simple module that provides a greeting function.
  """

  @doc """
  Returns a greeting for the given name.
  
  ## Examples
  
      iex> Greeter.greet("World")
      "Hello, World!"
      
      iex> Greeter.greet("Alice")
      "Hello, Alice!"
  """
  def greet(name) do
    "Hello, #{name}!"
  end
end