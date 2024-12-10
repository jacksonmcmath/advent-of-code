defmodule AdventOfCode.Y2024.D08 do
  @moduledoc """
  --- Day 8: Resonant Collinearity ---
  Puzzle Link: https://adventofcode.com/2024/day/8
  """
  @behaviour AdventOfCode.Puzzle

  alias AdventOfCode.Input.Grid

  defp input(), do: AdventOfCode.get_input!(2024, 8)

  @impl AdventOfCode.Puzzle
  def run(input \\ input()), do: {part_1(input), part_2(input)}

  @impl AdventOfCode.Puzzle
  def part_1(input) do
    {grid, rows, cols} = parse_input(input)

    grid
    |> Enum.reject(fn {_pos, val} -> val == "." end)
    |> Enum.group_by(fn {_pos, val} -> val end, fn {pos, _val} -> pos end)
    |> Enum.map(fn {_antenna, positions} ->
      pairs(positions)
      |> Enum.flat_map(&antinodes(&1, {rows, cols}))
      |> Enum.reject(fn {x, y} -> x < 0 or x >= rows or y < 0 or y >= cols end)
    end)
    |> List.flatten()
    |> Enum.uniq()
    |> Enum.count()
  end

  @impl AdventOfCode.Puzzle
  def part_2(input) do
    {grid, rows, cols} = parse_input(input)

    grid
    |> Enum.reject(fn {_pos, val} -> val == "." end)
    |> Enum.group_by(fn {_pos, val} -> val end, fn {pos, _val} -> pos end)
    |> Enum.map(fn {_antenna, positions} ->
      pairs(positions)
      |> Enum.flat_map(&antinodes(&1, {rows, cols}, nil))
      |> Enum.reject(fn {x, y} -> x < 0 or x >= rows or y < 0 or y >= cols end)
    end)
    |> List.flatten()
    |> Enum.uniq()
    |> Enum.count()
  end

  defp parse_input(input) do
    rows = String.split(input, "\n", trim: true)
    cols = rows |> hd() |> String.graphemes()
     {Grid.from_text(input), length(rows), length(cols)}
  end

  defp pairs([]), do: []
  defp pairs([head | tail]) do
    Enum.map(tail, fn elem -> {head, elem} end) ++ pairs(tail)
  end

  defp antinodes(pair, grid_size, depth \\ 1)

  defp antinodes({a, b}, _grid_size, depth) when depth == 1,
    do: [antinode(a, b), antinode(b, a)]

  defp antinodes({a, b}, grid_size, depth) when depth == nil do
    d = difference(a, b)
    expand_neg(a, d, grid_size, []) ++ expand_pos(b, d, grid_size, [])
  end

  defp antinode({ax, ay}, {bx, by}), do: {2 * bx - ax, 2 * by - ay}

  defp difference({ax, ay}, {bx, by}), do: {bx - ax, by - ay}

  defp expand_pos({x, y}, {dx, dy}, {rows, cols}, nodes) do
    if x < 0 or y < 0 or x >= rows or y >= cols do
      nodes
    else
      expand_pos({x + dx, y + dy}, {dx, dy}, {rows, cols}, [{x, y} | nodes])
    end
  end

  defp expand_neg({x, y}, {dx, dy}, {rows, cols}, nodes) do
    if x < 0 or y < 0 or x >= rows or y >= cols do
      nodes
    else
      expand_neg({x - dx, y - dy}, {dx, dy}, {rows, cols}, [{x, y} | nodes])
    end
  end
end
