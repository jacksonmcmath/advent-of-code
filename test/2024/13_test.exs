defmodule AdventOfCode.Y2024.D13Test do
  @moduledoc false
  use ExUnit.Case, async: true

  alias AdventOfCode.Y2024.D13, as: Solution

  @moduletag year: 2024, day: 13

  test "Year 2024, Day 13, part_1/1" do
    input = """
    Button A: X+94, Y+34
    Button B: X+22, Y+67
    Prize: X=8400, Y=5400

    Button A: X+26, Y+66
    Button B: X+67, Y+21
    Prize: X=12748, Y=12176

    Button A: X+17, Y+86
    Button B: X+84, Y+37
    Prize: X=7870, Y=6450

    Button A: X+69, Y+23
    Button B: X+27, Y+71
    Prize: X=18641, Y=10279
    """

    assert Solution.part_1(input) == 480
  end

  test "Year 2024, Day 13, part_2/1" do
    input = """
    Button A: X+94, Y+34
    Button B: X+22, Y+67
    Prize: X=8400, Y=5400

    Button A: X+26, Y+66
    Button B: X+67, Y+21
    Prize: X=12748, Y=12176

    Button A: X+17, Y+86
    Button B: X+84, Y+37
    Prize: X=7870, Y=6450

    Button A: X+69, Y+23
    Button B: X+27, Y+71
    Prize: X=18641, Y=10279
    """

    assert Solution.part_2(input) == 875_318_608_908
  end

  test "Year 2024, Day 13, run/0" do
    assert Solution.run() == {28_262, 101_406_661_266_314}
  end
end
