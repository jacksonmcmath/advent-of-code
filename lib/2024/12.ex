defmodule AdventOfCode.Y2024.D12 do
  @moduledoc """
  --- Day 12: Garden Groups ---
  Puzzle Link: https://adventofcode.com/2024/day/12
  """
  @behaviour AdventOfCode.Puzzle

  alias AdventOfCode.Input.Grid

  defp input(), do: AdventOfCode.get_input!(2024, 12)

  @impl AdventOfCode.Puzzle
  def run(input \\ input()), do: {part_1(input), part_2(input)}

  @impl AdventOfCode.Puzzle
  def part_1(input) do
    input
    |> parse_input()
    |> plots()
    |> Enum.map(fn {_, points} ->
      circumfence(points) * MapSet.size(points)
    end)
    |> Enum.sum()
  end

  @impl AdventOfCode.Puzzle
  def part_2(input) do
    input
    |> parse_input()
    |> plots()
    |> Enum.map(fn {_, plot} ->
      sides(plot) * MapSet.size(plot)
    end)
    |> Enum.sum()
  end

  defp parse_input(input) do
    Grid.from_text(input)
  end

  defp plots(map) do
    map
    |> Enum.group_by(&elem(&1, 1), &elem(&1, 0))
    |> Enum.flat_map(fn {kind, pts} ->
      for parcel <- parcels(MapSet.new(pts), []) do
        {kind, parcel}
      end
    end)
  end

  defp parcels(set, acc) do
    case Enum.take(set, 1) do
      [] ->
        acc

      [p] ->
        {parcel, rest} = flood(p, MapSet.new(), set)
        parcels(rest, [parcel | acc])
    end
  end

  defp flood(curr, visited, potential) do
    visited = MapSet.put(visited, curr)
    potential = MapSet.delete(potential, curr)

    for next <- Grid.surrounding_4(curr),
        next in potential,
        reduce: {visited, potential} do
      {v, p} -> flood(next, v, p)
    end
  end

  defp circumfence(set) do
    {{sx, _}, {ex, _}} = Enum.min_max_by(set, &elem(&1, 0))
    {{_, sy}, {_, ey}} = Enum.min_max_by(set, &elem(&1, 1))

    rows = (sx - 1)..(ex + 1)//1
    cols = (sy - 1)..(ey + 1)//1

    vert =
      rows
      |> Enum.map(fn x -> count_flips(cols, &({x, &1} in set)) end)
      |> Enum.sum()

    hori =
      cols
      |> Enum.map(fn y -> count_flips(rows, &({&1, y} in set)) end)
      |> Enum.sum()

    vert + hori
  end

  defp count_flips(enum, init \\ false, func) do
    Enum.reduce(enum, {0, init}, fn elem, {count, last} ->
      curr = func.(elem)
      {count + as_int(last != curr), curr}
    end)
    |> elem(0)
  end

  defp as_int(false), do: 0
  defp as_int(true), do: 1

  defp sides(set) do
    xy = do_count(set, 0, 1)
    yx = do_count(set, 1, 0)

    xy + yx
  end

  defp do_count(set, a, b) do
    set
    |> Enum.group_by(&elem(&1, a), &elem(&1, b))
    |> Enum.sort()
    |> Enum.map(fn {_, row} -> row |> Enum.map(&(&1..&1)) |> RangeSet.new() end)
    |> Enum.chunk_every(2, 1, [RangeSet.new()])
    |> Enum.flat_map(fn [top, bot] ->
      top.ranges
      |> Enum.map(fn a..b//_ ->
        as_int(not Enum.any?(bot.ranges, &(a == &1.first))) +
          as_int(not Enum.any?(bot.ranges, &(b == &1.last)))
      end)
    end)
    |> Enum.sum()
  end
end
