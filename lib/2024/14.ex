defmodule AdventOfCode.Y2024.D14 do
  @moduledoc """
  --- Day 14: Restroom Redoubt ---
  Puzzle Link: https://adventofcode.com/2024/day/14
  """
  @behaviour AdventOfCode.Puzzle

  @w 101
  @h 103

  defp input(), do: AdventOfCode.get_input!(2024, 14)

  @impl AdventOfCode.Puzzle
  def run(input \\ input()), do: {part_1(input), part_2(input)}

  @impl AdventOfCode.Puzzle
  def part_1(input) do
    input
    |> parse_input()
    |> move(100)
    |> Enum.group_by(fn robot -> quad(robot) end)
    |> Map.new(fn {k, l} -> {k, length(l)} end)
    |> Map.drop([nil])
    |> Map.values()
    |> Enum.product()
  end

  @impl AdventOfCode.Puzzle
  def part_2(_input) do
    :not_implemented
  end

  defp parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(fn row ->
      ["p=" <> p, "v=" <> v] = String.split(row, " ")

      p = p |> String.split(",") |> Enum.map(&String.to_integer/1) |> List.to_tuple()
      v = v |> String.split(",") |> Enum.map(&String.to_integer/1) |> List.to_tuple()

      %{p: p, v: v}
    end)
  end

  defp move(robots, n), do: Enum.map(robots, &do_move(&1, n))

  defp do_move(%{p: {x, y}, v: {vx, vy}}, by) do
    x = Integer.mod(x + vx * by, @w)
    y = Integer.mod(y + vy * by, @h)

    %{p: {x, y}, v: {vx, vy}}
  end

  defp quad(%{p: {x, y}}) do
    hw = div(@w - 1, 2)
    hh = div(@h - 1, 2)

    if x == hw or y == hh do
      nil
    else
      {sign(x - hw), sign(y - hh)}
    end
  end

  defp sign(0), do: 0
  defp sign(n) when n < 0, do: -1
  defp sign(n) when n > 0, do: 1
end
