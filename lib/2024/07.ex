defmodule AdventOfCode.Y2024.D07 do
  @moduledoc """
  --- Day 7: Bridge Repair ---
  Puzzle Link: https://adventofcode.com/2024/day/7
  """
  @behaviour AdventOfCode.Puzzle

  defp input(), do: AdventOfCode.get_input!(2024, 7)

  @impl AdventOfCode.Puzzle
  def run(input \\ input()), do: {part_1(input), part_2(input)}

  @impl AdventOfCode.Puzzle
  def part_1(input) do
    input
    |> parse_input()
    |> Enum.map(fn {ans, ops} -> {ans, solvable?(ans, ops)} end)
    |> Enum.filter(fn {_ans, solved?} -> solved? end)
    |> Enum.map(fn {ans, _solved?} -> ans end)
    |> Enum.sum()
  end

  @impl AdventOfCode.Puzzle
  def part_2(input) do
    input
    |> parse_input()
    |> Enum.map(fn {ans, ops} -> {ans, solvable?(ans, ops, ~w[+ * ||])} end)
    |> Enum.filter(fn {_ans, solved?} -> solved? end)
    |> Enum.map(fn {ans, _solved?} -> ans end)
    |> Enum.sum()
  end

  defp parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&parse_line/1)
  end

  defp parse_line(line) do
    [ans | rest] = String.split(line, ": ", trim: true)
    operands =
      rest
      |> hd()
      |> String.split(" ", trim: true)
      |> Enum.map(&String.to_integer/1)
    {String.to_integer(ans), operands}
  end

  def solvable?(answer, operands, operations \\ ~w[+ *])

  def solvable?(ans, [a | []], _), do: ans == a

  def solvable?(ans, [a, b | []], ops),
    do: a + b == ans or a * b == ans or ("||" in ops and concat(a, b) == ans)

  def solvable?(ans, [a, b | rest], ops) do
    solvable?(ans, [a + b | rest], ops) or solvable?(ans, [a * b | rest], ops)
    or ("||" in ops and solvable?(ans, [concat(a, b) | rest], ops))
  end

  defp concat(a, b) do
    [a, b]
    |> Enum.map(&Integer.to_string/1)
    |> Enum.join("")
    |> String.to_integer()
  end
end
