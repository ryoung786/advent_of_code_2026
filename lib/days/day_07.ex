defmodule Day07 do
  @input Input.read_file("07.input")

  def a(input \\ @input) do
    map =
      input
      |> String.split("\n", trim: true)
      |> Map.new(&parse/1)

    coords(map, map["SHOVEL"])
  end

  def b(input \\ @input) do
    map =
      input
      |> String.split("\n", trim: true)
      |> Map.new(&parse/1)

    Enum.each(Map.keys(map), &dig(map, &1, map[&1]))

    dig(map, "SHOVEL", map["SHOVEL"])
    Process.get(:holes) |> Map.reject(fn {_, xy} -> xy == nil end)
  end

  def parse(line) do
    cond do
      String.contains?(line, "between") ->
        [a, b, c] = String.split(line, [" is between ", " and "], trim: true)
        {a, {:between, b, c}}

      String.contains?(line, "from") ->
        [a, b, c, d] = String.split(line, [" is ", ",", " from "], trim: true)
        {a, {:translate, d, String.to_integer(b), String.to_integer(c)}}

      true ->
        [a, b, c] = String.split(line, [" is at ", ","], trim: true)
        {b, c} = {String.to_integer(b), String.to_integer(c)}
        m = Process.get(:holes, %{})
        Process.put(:holes, Map.put(m, a, {b, c}))
        {a, {:at, b, c}}
    end
  end

  def coords(_map, {:at, x, y}), do: {x, y}

  def coords(map, {:translate, node, dx, dy}) do
    {x, y} = coords(map, map[node])
    {x + dx, y + dy}
  end

  def coords(map, {:between, a, b}) do
    {ax, ay} = coords(map, map[a])
    {bx, by} = coords(map, map[b])
    {div(ax + bx, 2), div(ay + by, 2)}
  end

  def dig(_map, node, nil) do
    m = Process.get(:holes)
    Process.put(:holes, Map.put(m, node, nil))
    nil
  end

  def dig(_map, node, {:at, x, y}) do
    m = Process.get(:holes)
    Process.put(:holes, Map.put(m, node, {x, y}))
    {x, y}
  end

  def dig(map, n, {:translate, node, dx, dy}) do
    if node == "X", do: IO.inspect({n, :translate, node, dx, dy}, label: "[xxx] ")
    m = Process.get(:holes)

    if m[n] do
      m[n]
    else
      IO.inspect(n, label: "[xxx] digging translate node")

      loc =
        case dig(map, node, map[node]) do
          nil -> nil
          {x, y} -> {x + dx, y + dy}
        end

      m = Process.get(:holes)
      Process.put(:holes, Map.put(m, n, loc))
      loc
    end
  end

  def dig(map, node, {:between, a, b}) do
    if a == "X" || b == "X", do: IO.inspect({node, :between, a, b}, label: "[xxx] ")
    m = Process.get(:holes)

    if m[node] do
      m[node]
    else
      loc =
        case {dig(map, a, map[a]), dig(map, b, map[b])} do
          {nil, _} -> nil
          {_, nil} -> nil
          {{ax, ay}, {bx, by}} -> {div(ax + bx, 2), div(ay + by, 2)}
        end

      m = Process.get(:holes)
      Process.put(:holes, Map.put(m, node, loc))
      loc
    end
  end
end
