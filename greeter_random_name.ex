defmodule Greeter do
  @moduledoc """
  Модуль приветствия
  """

  @doc """
  Возвращает приветствие для заданного имени.
  """
  def hello(name) do
    "Hello, #{name}!"
  end
end
