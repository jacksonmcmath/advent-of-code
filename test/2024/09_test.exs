defmodule AdventOfCode.Y2024.D09Test do
  @moduledoc false
  use ExUnit.Case, async: true

  alias AdventOfCode.Y2024.D09, as: Solution

  @moduletag year: 2024, day: 9

  test "Year 2024, Day 09, part_1/1" do
    input = "2333133121414131402"

    assert Solution.part_1(input) == 1928
  end

  test "Year 2024, Day 09, part_2/1" do
    input = "2333133121414131402"

    assert Solution.part_2(input) == 2858
  end

  test "Year 2024, Day 09, run/0" do
    assert Solution.run() == {6_310_675_819_476, 6_335_972_980_679}
  end
end
