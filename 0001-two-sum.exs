defmodule Solution do
  @spec two_sum(nums :: [integer], target :: integer) :: [integer]
  def two_sum(nums, target) do
    with_index = Enum.with_index(nums)
    map = Map.new(with_index)
    two_sums_helper(with_index, map, target)
  end

  defp two_sums_helper([{h, idx} | rest], map, target) do
    if other_idx = Map.get(map, target - h) do
      if other_idx != idx do
        [idx, other_idx]
      else
        two_sums_helper(rest, map, target)
      end
    else
      two_sums_helper(rest, map, target)
    end
  end
end
