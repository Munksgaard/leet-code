# Definition for singly-linked list.
#
defmodule ListNode do
  @type t :: %__MODULE__{
          val: integer,
          next: ListNode.t() | nil
        }
  defstruct val: 0, next: nil

  def from_list([]), do: nil

  def from_list([x | xs]) do
    %ListNode{val: x, next: from_list(xs)}
  end

  def to_list(nil), do: []

  def to_list(%__MODULE__{} = l) do
    [l.val | to_list(l.next)]
  end
end

defmodule Solution do
  @spec add_two_numbers(l1 :: ListNode.t() | nil, l2 :: ListNode.t() | nil) :: ListNode.t() | nil
  def add_two_numbers(l1, l2) do
    add_two_numbers(l1, l2, 0)
  end

  defp add_two_numbers(nil, nil, 0), do: nil
  defp add_two_numbers(nil, nil, mente), do: %ListNode{val: mente, next: nil}

  defp add_two_numbers(%ListNode{} = l1, nil, mente) do
    {new_val, new_mente} = add_mente(l1.val, mente)

    %ListNode{val: new_val, next: add_two_numbers(l1.next, nil, new_mente)}
  end

  defp add_two_numbers(nil, %ListNode{} = l2, mente) do
    {new_val, new_mente} = add_mente(l2.val, mente)
    %ListNode{val: new_val, next: add_two_numbers(l2.next, nil, new_mente)}
  end

  defp add_two_numbers(%ListNode{} = l1, %ListNode{} = l2, mente) do
    {new_val, new_mente} = add_mente(l1.val + l2.val, mente)

    %ListNode{val: new_val, next: add_two_numbers(l1.next, l2.next, new_mente)}
  end

  defp add_mente(x, mente) do
    res = x + mente

    if res >= 10 do
      {res - 10, 1}
    else
      {res, 0}
    end
  end
end
