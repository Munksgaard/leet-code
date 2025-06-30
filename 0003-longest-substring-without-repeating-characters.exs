defmodule Solution do
  @spec length_of_longest_substring(s :: String.t()) :: integer
  def length_of_longest_substring(s) do
    helper(s, :queue.new(), MapSet.new(), 0, 0)
  end

  defp helper(<<>>, _queue, _map_set, current, longest) do
    max(longest, current)
  end

  defp helper(<<c, rest::binary>>, queue, map_set, current, longest) do
    if MapSet.member?(map_set, c) do
      {new_queue, new_map_set, dropped} = drop_until(c, queue, map_set, 0)

      new_queue = :queue.in(c, new_queue)
      # Don't need to insert into map, `drop_until` left it in.
      helper(rest, new_queue, new_map_set, current - dropped, longest)
    else
      helper(
        rest,
        :queue.in(c, queue),
        MapSet.put(map_set, c),
        current + 1,
        max(longest, current + 1)
      )
    end
  end

  defp drop_until(c, queue, map_set, dropped) do
    {{:value, queue_elem}, new_queue} = :queue.out(queue)

    if queue_elem == c do
      # Don't need to delete elem from map, since it'll be inserted again
      {new_queue, map_set, dropped}
    else
      new_map_set = MapSet.delete(map_set, queue_elem)
      drop_until(c, new_queue, new_map_set, dropped + 1)
    end
  end
end
