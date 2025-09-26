defmodule GreetingModule do
  @doc """
  Возвращает приветственное сообщение для заданного имени.
  """
  def greet(name) do
    "Hello, #{name}!"
  end
end