defmodule ListReverse do
  @doc """
  Reverses a list using recursion.
  """
  def reverse([]), do: []

  def reverse([head | tail]) do
    reverse(tail) ++ [head]
  end

  @doc """
  Alternative implementation using an accumulator for better performance.
  """
  def reverse_optimized(list), do: reverse_optimized(list, [])

  def reverse_optimized([], acc), do: acc

  def reverse_optimized([head | tail], acc) do
    reverse_optimized(tail, [head | acc])
  end
end