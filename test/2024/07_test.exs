defmodule AdventOfCode.Y2024.D07Test do
  @moduledoc false
  use ExUnit.Case, async: true

  alias AdventOfCode.Y2024.D07, as: Solution

  @moduletag year: 2024, day: 7

  test "Year 2024, Day 07, part_1/1" do
    input = """
    190: 10 19
    3267: 81 40 27
    83: 17 5
    156: 15 6
    7290: 6 8 6 15
    161011: 16 10 13
    192: 17 8 14
    21037: 9 7 18 13
    292: 11 6 16 20
    """

    assert Solution.part_1(input) == 3749
  end

  test "Year 2024, Day 07, part_2/1" do
    input = """
    190: 10 19
    3267: 81 40 27
    83: 17 5
    156: 15 6
    7290: 6 8 6 15
    161011: 16 10 13
    192: 17 8 14
    21037: 9 7 18 13
    292: 11 6 16 20
    """

    assert Solution.part_2(input) == 11_387
  end

  test "Year 2024, Day 07, run/0" do
    assert Solution.run() == {1_260_333_054_159, 162_042_343_638_683}
  end
end
