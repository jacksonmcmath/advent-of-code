defmodule AdventOfCode.Y2026.D01Test do
  @moduledoc false
  use ExUnit.Case, async: true

  alias AdventOfCode.Y2026.D01, as: Solution

  @moduletag year: 2026, day: 1

  test "Year 2026, Day 01, part_1/1" do
    input = """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """

    assert Solution.part_1(input) == 186_276
  end

  test "Year 2026, Day 01, part_2/1" do
    input = """
    57
    57
    55
    57
    76
    78
    57
    45
    43
    78
    43
    76
    43
    78
    57
    45
    57
    76
    43
    43
    76
    """

    assert Solution.part_2(input) == 193_050
  end

  @tag skip: "not solved"
  test "Year 2026, Day 01, run/0" do
    assert Solution.run() == {281_965_740, 143_638_748}
  end
end
