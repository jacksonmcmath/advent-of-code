defmodule AdventOfCode.Y2024.D10Test do
  @moduledoc false
  use ExUnit.Case, async: true

  alias AdventOfCode.Y2024.D10, as: Solution

  @moduletag year: 2024, day: 10

  test "Year 2024, Day 10, part_1/1" do
    input = """
    89010123
    78121874
    87430965
    96549874
    45678903
    32019012
    01329801
    10456732
    """

    assert Solution.part_1(input) == 36
  end

  test "Year 2024, Day 10, part_2/1" do
    input = """
    89010123
    78121874
    87430965
    96549874
    45678903
    32019012
    01329801
    10456732
    """

    assert Solution.part_2(input) == 81
  end

  test "Year 2024, Day 10, run/0" do
    assert Solution.run() == {538, 1110}
  end
end
