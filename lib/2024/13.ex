defmodule AdventOfCode.Y2024.D13 do
  @moduledoc """
  --- Day 13: Claw Contraption ---
  Puzzle Link: https://adventofcode.com/2024/day/13
  """
  @behaviour AdventOfCode.Puzzle

  defp input(), do: AdventOfCode.get_input!(2024, 13)

  @impl AdventOfCode.Puzzle
  def run(input \\ input()), do: {part_1(input), part_2(input)}

  @impl AdventOfCode.Puzzle
  def part_1(input) do
    input
    |> parse_input()
    |> Enum.map(&solve/1)
    |> Enum.map(fn
      nil -> 0
      {a, b} -> a * 3 + b * 1
    end)
    |> Enum.sum()
  end

  @impl AdventOfCode.Puzzle
  def part_2(input) do
    input
    |> parse_input()
    |> Enum.map(fn %{p: {px, py}} = game ->
      add = 10_000_000_000_000
      %{game | p: {px + add, py + add}}
    end)
    |> Enum.map(&solve/1)
    |> Enum.map(fn
      nil -> 0
      {a, b} -> a * 3 + b * 1
    end)
    |> Enum.sum()
  end

  defp parse_input(input) do
    input
    |> String.split("\n\n", trim: true)
    |> Enum.map(fn game ->
      [
        "Button A: X+" <> <<ax::2-binary>> <> ", Y+" <> <<ay::2-binary>>,
        "Button B: X+" <> <<bx::2-binary>> <> ", Y+" <> <<by::2-binary>>,
        "Prize: " <> prize_pos
      ] = String.split(game, "\n", trim: true)

      ["X=" <> px, "Y=" <> py] = String.split(prize_pos, ", ")

      %{
        a: {String.to_integer(ax), String.to_integer(ay)},
        b: {String.to_integer(bx), String.to_integer(by)},
        p: {String.to_integer(px), String.to_integer(py)}
      }
    end)
  end

  defp solve(%{a: {ax, ay}, b: {bx, by}, p: {px, py}}) do
    det_a = ax * by - bx * ay
    det_x = px * by - bx * py
    det_y = ax * py - px * ay

    if rem(det_x, det_a) == 0 do
      {div(det_x, det_a), div(det_y, det_a)}
    end
  end
end
