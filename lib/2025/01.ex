defmodule AdventOfCode.Y2025.D01 do
  @moduledoc """
  --- Day 1: Secret Entrance ---
  Puzzle Link: https://adventofcode.com/2025/day/1
  """
  @behaviour AdventOfCode.Puzzle

  defp input(), do: AdventOfCode.get_input!(2025, 1)

  @impl AdventOfCode.Puzzle
  def run(input \\ input()), do: {part_1(input), part_2(input)}

  @impl AdventOfCode.Puzzle
  def part_1(_input) do
    :not_implemented
  end

  @impl AdventOfCode.Puzzle
  def part_2(_input) do
    :not_implemented
  end

  defp parse_input(input) do
    input
  end
end
