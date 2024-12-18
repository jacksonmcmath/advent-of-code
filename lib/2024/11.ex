defmodule AdventOfCode.Y2024.D11 do
  @moduledoc """
  --- Day 11: Plutonian Pebbles ---
  Puzzle Link: https://adventofcode.com/2024/day/11
  """
  require Integer
  @behaviour AdventOfCode.Puzzle

  defp input(), do: AdventOfCode.get_input!(2024, 11)

  @impl AdventOfCode.Puzzle
  def run(input \\ input()), do: {part_1(input), part_2(input)}

  @impl AdventOfCode.Puzzle
  def part_1(input) do
    stones = parse_input(input)

    1..25
    |> Enum.reduce(stones, fn _i, acc ->
      blink(acc)
    end)
    |> Map.values()
    |> Enum.sum()
  end

  @impl AdventOfCode.Puzzle
  def part_2(input) do
    stones = parse_input(input)

    1..75
    |> Enum.reduce(stones, fn _i, acc ->
      blink(acc)
    end)
    |> Map.values()
    |> Enum.sum()
  end

  defp parse_input(input) do
    input
    |> String.trim()
    |> String.split(" ", trim: true)
    |> Enum.map(&String.to_integer/1)
    |> Enum.frequencies()
  end

  def blink(list), do: Enum.reduce(list, %{}, &change/2)

  defp change({0, count}, map), do: update(map, 1, count)

  defp change({n, count}, map) do
    len = len(n)

    if rem(len, 2) == 0 do
      half = 10 ** div(len, 2)

      map
      |> update(div(n, half), count)
      |> update(rem(n, half), count)
    else
      update(map, n * 2024, count)
    end
  end

  defp len(n) when n < 10, do: 1
  defp len(n) when n < 100, do: 2
  defp len(n) when n < 1000, do: 3
  defp len(n) when n < 10_000, do: 4
  defp len(n), do: ceil(:math.log10(n))

  defp update(map, key, val), do: Map.update(map, key, val, &(&1 + val))
end
