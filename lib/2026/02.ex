defmodule AdventOfCode.Y2026.D02 do
  @moduledoc """
  --- Day 2: Fulminating Farmland ---
  Puzzle Link: https://adventofcode.com/2026/day/2
  """
  @behaviour AdventOfCode.Puzzle

  defp input(), do: AdventOfCode.get_input!(2026, 2)

  @impl AdventOfCode.Puzzle
  def run(input \\ input()), do: {part_1(input), part_2(input)}

  @impl AdventOfCode.Puzzle
  def part_1(input) do
    input
    |> parse_input()
    |> Enum.reduce({"r", 0}, fn n, {c, acc} -> {n, acc + distance(c, n)} end)
    |> elem(1)
  end

  @impl AdventOfCode.Puzzle
  def part_2(input) do
    input
    |> parse_input()
    |> optimize()
    |> Enum.reduce({"r", 0}, fn n, {c, acc} -> {n, acc + distance(c, n)} end)
    |> elem(1)

  end

  defp parse_input(input) do
    input
    |> String.trim("\n")
    |> String.split("", trim: true)
  end

  @mapping %{"r" => 1, "o" => 2, "y" => 3, "g" => 4, "b" => 5, "v" => 6}

  defp distance(current, next) do
    case @mapping[next] - @mapping[current] do
      d when d > 0 -> d
      d -> d + 6
    end
  end

  @optimized_mapping %{"r" => 6, "o" => 1, "y" => 2, "g" => 3, "b" => 4, "v" => 5}

  defp optimize(program) do
    program
    |> Enum.sort_by(&(@optimized_mapping[&1]), :desc)
  end
end
