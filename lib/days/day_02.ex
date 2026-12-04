defmodule Day02 do
  @input Input.read_file("02.input")

  @waypoints "roygbv" |> String.graphemes() |> Enum.with_index() |> Map.new()

  def a do
    solve(@input)
  end

  def b do
    freq = @input |> String.graphemes() |> Enum.frequencies()

    input =
      repeat("r", freq) <>
        repeat("v", freq) <>
        repeat("b", freq) <>
        repeat("g", freq) <>
        repeat("y", freq) <>
        repeat("o", freq)

    solve(input)
  end

  def solve(input) do
    input
    |> String.graphemes()
    |> Enum.reduce({"r", 0}, fn wp, {cur, dist} ->
      {wp, dist + distance(cur, wp)}
    end)
  end

  def distance(a, b) do
    case @waypoints[b] - @waypoints[a] do
      0 -> 6
      n when n < 0 -> 6 + n
      n -> n
    end
  end

  defp repeat(ch, %{} = freq), do: repeat(ch, Map.get(freq, ch, 0))
  defp repeat(_ch, 0), do: ""
  defp repeat(ch, n), do: Enum.join(for _ <- 1..n, do: ch)
end
