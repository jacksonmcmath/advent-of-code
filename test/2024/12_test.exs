defmodule AdventOfCode.Y2024.D12Test do
  @moduledoc false
  use ExUnit.Case, async: true

  alias AdventOfCode.Y2024.D12, as: Solution

  @moduletag year: 2024, day: 12

  test "Year 2024, Day 12, part_1/1" do
    input = """
    AAAA
    BBCD
    BBCC
    EEEC
    """

    assert Solution.part_1(input) == 140
  end

  test "Year 2024, Day 12, part_2/1" do
    input = """
    AAAA
    BBCD
    BBCC
    EEEC
    """

    assert Solution.part_2(input) == 80
  end

  test "Year 2024, Day 12, run/0" do
    assert Solution.run() == {1_488_414, 911_750}
  end
end
