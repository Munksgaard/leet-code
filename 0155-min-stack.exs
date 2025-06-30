defmodule MinStack do
  @spec init_() :: any
  def init_() do
    if GenServer.whereis(__MODULE__) do
      Agent.stop(__MODULE__)
    end

    Agent.start_link(fn -> [] end, name: __MODULE__)
  end

  @spec push(val :: integer) :: any
  def push(val) do
    Agent.update(__MODULE__, fn
      [{_x, min} = head | rest] -> [{val, min(min, val)}, head | rest]
      [] -> [{val, val}]
    end)
  end

  @spec pop() :: any
  def pop() do
    Agent.update(__MODULE__, fn [_head | rest] -> rest end)
  end

  @spec top() :: integer
  def top() do
    Agent.get(__MODULE__, fn [{val, _min} | _rest] -> val end)
  end

  @spec get_min() :: integer
  def get_min() do
    Agent.get(__MODULE__, fn [{_val, min} | _rest] -> min end)
  end
end

# Your functions will be called as such:
# MinStack.init_()
# MinStack.push(val)
# MinStack.pop()
# param_3 = MinStack.top()
# param_4 = MinStack.get_min()

# MinStack.init_ will be called before every test case, in which you can do some necessary initializations.
