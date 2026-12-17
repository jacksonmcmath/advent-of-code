defmodule AdventOfCode.Y2024.D14Test do
  @moduledoc false
  use ExUnit.Case, async: true

  alias AdventOfCode.Y2024.D14, as: Solution

  @moduletag year: 2024, day: 14

  test "Year 2024, Day 14, part_1/1" do
    input = """
    p=0,4 v=3,-3
    p=6,3 v=-1,-3
    p=10,3 v=-1,2
    p=2,0 v=2,-1
    p=0,0 v=1,3
    p=3,0 v=-2,-2
    p=7,6 v=-1,-3
    p=3,0 v=-1,-2
    p=9,3 v=2,3
    p=7,3 v=-1,2
    p=2,4 v=2,-3
    p=9,5 v=-3,-3
    """

    assert Solution.part_1(input) == 12
  end

  @tag skip: "not implemented"
  test "Year 2024, Day 14, part_2/1" do
    input = nil

    assert Solution.part_2(input) == :not_implemented
  end

  test "Year 2024, Day 14, run/0" do
    assert Solution.run() == {216_772_608, :not_implemented}
  end
end
