defmodule GreetingModule do
  @doc """
  Функция приветствия. Выводит сообщение на экран.
  """
  def greet(name) do
    IO.puts("Привет, #{name}!")
  end
end