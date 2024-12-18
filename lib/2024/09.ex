defmodule AdventOfCode.Y2024.D09 do
  @moduledoc """
  --- Day 9: Disk Fragmenter ---
  Puzzle Link: https://adventofcode.com/2024/day/9
  """
  @behaviour AdventOfCode.Puzzle

  defp input(), do: AdventOfCode.get_input!(2024, 9)

  @impl AdventOfCode.Puzzle
  def run(input \\ input()), do: {part_1(input), part_2(input)}

  @impl AdventOfCode.Puzzle
  def part_1(input) do
    disk = parse_input(input)

    Enum.reduce(disk, 0, fn
      {_, nil}, acc -> acc
      {len, _idx}, acc -> acc + len
    end)
    |> compact(disk, Enum.reverse(disk), [])
    |> checksum()
  end

  @impl AdventOfCode.Puzzle
  def part_2(input) do
    disk = parse_input(input)

    disk
    |> Enum.reverse()
    |> Enum.reduce(disk, fn
      {_, nil}, acc -> acc
      file, acc -> do_run(acc, file, [])
    end)
    |> checksum()
  end

  defp parse_input(input) do
    input
    |> String.trim()
    |> String.graphemes()
    |> Enum.map(&String.to_integer/1)
    |> Enum.zip(Stream.from_index() |> Stream.intersperse(nil))
  end

  defp checksum(disk) do
    disk
    |> Enum.reduce({0, 0}, fn
      {gap, nil}, {pos, sum} ->
        {pos + gap, sum}

      {len, idx}, {pos, sum} ->
        {pos + len, (Enum.sum(pos..(pos + len - 1)) * idx) + sum}
    end)
    |> elem(1)
  end

  defp compact(0, _disk, _rdisk, acc),
    do: Enum.reverse(acc)

  defp compact(left, [{0, nil} | disk], rdisk, acc),
    do: compact(left, disk, rdisk, acc)

  defp compact(left, disk, [{_used_len, nil} | rdisk], acc),
    do: compact(left, disk, rdisk, acc)

  defp compact(left, disk, [{0, _idx} | rdisk], acc),
    do: compact(left, disk, rdisk, acc)

  defp compact(left, [{free_len, nil} | disk], [{used_len, idx} | rdisk], acc) do
    fill = min(free_len, used_len)

    compact(
      left - fill,
      [{free_len - fill, nil} | disk],
      [{used_len - fill, idx} | rdisk],
      [{fill, idx} | acc]
    )
  end

  defp compact(left, [{_len, idx} | disk], [{len, ridx} | rdisk], acc) when idx == ridx,
    do: compact(left - len, disk, rdisk, [{len, ridx} | acc])

  defp compact(left, [{len, idx} | disk], rdisk, acc) when is_integer(idx),
    do: compact(left - len, disk, rdisk, [{len, idx} | acc])

  defp do_run([], _, acc), do: Enum.reverse(acc)

  defp do_run([file | _] = list, file, acc), do: Enum.reverse(acc, list)

  defp do_run([{len, nil} | rest], {len, idx}, acc),
    do: Enum.reverse(acc, [{len, idx} | rep(rest, {len, idx})])

  defp do_run([{gap, nil} | rest], {len, idx}, acc) when len < gap,
    do: Enum.reverse(acc, [{len, idx}, {gap - len, nil} | rep(rest, {len, idx})])

  defp do_run([hd | rest], file, acc), do: do_run(rest, file, [hd | acc])

  defp rep([{a, nil}, file, {b, nil} | rest], {len, _} = file), do: [{a + len + b, nil} | rest]
  defp rep([{a, nil}, file | rest], {len, _} = file), do: [{a + len, nil} | rest]
  defp rep([file, {b, nil} | rest], {len, _} = file), do: [{len + b, nil} | rest]
  defp rep([file | rest], {len, _} = file), do: [{len, nil} | rest]
  defp rep([hd | rest], file), do: [hd | rep(rest, file)]
end
