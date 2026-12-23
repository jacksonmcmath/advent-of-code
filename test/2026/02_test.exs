defmodule AdventOfCode.Y2026.D02Test do
  @moduledoc false
  use ExUnit.Case, async: true

  alias AdventOfCode.Y2026.D02, as: Solution

  @moduletag year: 2026, day: 2

  test "Year 2026, Day 02, part_1/1" do
    assert Solution.part_1("obbvb") == 16
    assert Solution.part_1("roygbv") == 11
    assert Solution.part_1("vbgyor") == 30
    assert Solution.part_1("vvvvvv") == 35
  end

  test "Year 2026, Day 02, part_2/1" do
    assert Solution.part_2("rybryb") == 32
    assert Solution.part_2("vrvbvg") == 33
    assert Solution.part_2("groovyyoyo") == 55
    assert Solution.part_2("roygbvroygbvroygbv") == 103
  end

  @tag skip: "not solved"
  test "Year 2026, Day 02, run/0" do
    assert Solution.run() == {:not_implemented, :not_implemented}
  end
end
