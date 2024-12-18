defmodule AdventOfCode.Y2024.D11Test do
  @moduledoc false
  use ExUnit.Case, async: true

  alias AdventOfCode.Y2024.D11, as: Solution

  @moduletag year: 2024, day: 11

  test "Year 2024, Day 11, part_1/1" do
    input = "125 17"

    assert Solution.part_1(input) == 55_312
  end

  test "Year 2024, Day 11, part_2/1" do
    input = "125 17"

    assert Solution.part_2(input) == 65_601_038_650_482
  end

  test "Year 2024, Day 11, run/0" do
    assert Solution.run() == {191_690, 228_651_922_369_703}
  end
end
