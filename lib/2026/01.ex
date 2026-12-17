defmodule AdventOfCode.Y2026.D01 do
  @moduledoc """
  --- Day 1: Dusty Shed ---
  Puzzle Link: https://adventofcode.com/2026/day/1
  """
  @behaviour AdventOfCode.Puzzle

  defp input(), do: AdventOfCode.get_input!(2026, 1)

  @impl AdventOfCode.Puzzle
  def run(input \\ input()), do: {part_1(input), part_2(input)}

  @impl AdventOfCode.Puzzle
  def part_1(input) do
    input
    |> parse_input()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_item, count} -> count end, :desc)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {item, _count}, acc -> item * acc end)
  end

  @impl AdventOfCode.Puzzle
  def part_2(input) do
    input
    |> parse_input()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_item, count} -> count end, :asc)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {item, _count}, acc -> item * acc end)
  end

  defp parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
  end
end
