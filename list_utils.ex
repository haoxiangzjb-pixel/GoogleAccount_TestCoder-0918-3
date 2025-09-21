defmodule ListUtils do
  @moduledoc """
  A module containing utility functions for list manipulation.
  """

  @doc """
  Reverses a list.
  
  ## Examples
  
      iex> ListUtils.reverse([1, 2, 3])
      [3, 2, 1]
      
      iex> ListUtils.reverse([])
      []
      
      iex> ListUtils.reverse([:a, :b, :c, :d])
      [:d, :c, :b, :a]
  """
  def reverse(list) do
    reverse(list, [])
  end
  
  # Private helper function that does the actual recursion
  defp reverse([], acc), do: acc
  defp reverse([head | tail], acc) do
    reverse(tail, [head | acc])
  end
end