defmodule AdventOfCode.Y2024.D10 do
  @moduledoc """
  --- Day 10: Hoof It ---
  Puzzle Link: https://adventofcode.com/2024/day/10
  """
  @behaviour AdventOfCode.Puzzle

  alias AdventOfCode.Input.Grid

  defp input(), do: AdventOfCode.get_input!(2024, 10)

  @impl AdventOfCode.Puzzle
  def run(input \\ input()), do: {part_1(input), part_2(input)}

  @impl AdventOfCode.Puzzle
  def part_1(input) do
    grid =  parse_input(input)

    grid
    |> Enum.filter(fn {_, val} -> val == 0 end)
    |> Enum.map(fn trailhead ->
      navigate(grid, trailhead)
      |> MapSet.new(&hd/1)
      |> MapSet.size()
    end)
    |> Enum.sum()
  end

  @impl AdventOfCode.Puzzle
  def part_2(input) do
    grid =  parse_input(input)

    grid
    |> Enum.filter(fn {_, val} -> val == 0 end)
    |> Enum.map(fn trailhead ->
      navigate(grid, trailhead)
      |> MapSet.size()
    end)
    |> Enum.sum()
  end

  defp parse_input(input) do
    input
    |> Grid.from_text()
    |> Enum.map(fn {pos, val} -> {pos, String.to_integer(val)} end)
    |> Map.new()
  end

  defp navigate(map, trailhead), do: navigate(map, trailhead, []) |> MapSet.new()
  defp navigate(_map, {cur, 9}, acc), do: [[{cur, 9} | acc]]
  defp navigate(map, {cur, el}, acc) do
    cur
    |> Grid.surrounding_4()
    |> then(&Map.take(map, &1))
    |> Enum.filter(fn {_, h} -> el + 1 == h end)
    |> Enum.flat_map(&navigate(map, &1, [{cur, el} | acc]))
  end
end
