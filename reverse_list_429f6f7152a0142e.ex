defmodule ReverseList do
  @doc """
  Reverses a list.
  """
  def reverse(list) do
    do_reverse(list, [])
  end

  defp do_reverse([], acc), do: acc
  defp do_reverse([head | tail], acc), do: do_reverse(tail, [head | acc])
end

# Example usage:
# IO.inspect(ReverseList.reverse([1, 2, 3, 4, 5])) # [5, 4, 3, 2, 1]