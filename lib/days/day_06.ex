defmodule Day06 do
  @input Input.read_file("06.input")

  def a(input \\ @input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.reduce(%{}, fn line, graph ->
      {node, conns} = parse_line(line)

      Enum.reduce(conns, graph, fn conn, graph ->
        graph
        |> Map.put(node, [conn | Map.get(graph, node, [])])
        |> Map.put(conn, [node | Map.get(graph, conn, [])])
      end)
    end)
    |> process()
  end

  def b(input \\ @input) do
    input
  end

  defp parse_line(line) do
    [a, b] = String.split(line, "-")
    connections = b |> String.split(",") |> Enum.map(&String.to_integer/1)
    {String.to_integer(a), connections}
  end

  def process(graph) when map_size(graph) == 1 do
    graph |> Map.keys() |> List.first()
  end

  def process(graph) do
    # remove border
    border = graph |> Map.filter(fn {_, lst} -> Enum.count(lst) < 4 end) |> Map.keys()

    graph
    |> Map.reject(fn {k, _} -> k in border end)
    |> Map.new(fn {k, lst} -> {k, lst -- border} end)
    |> process()
  end

  def test do
    """
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
    """
  end
end
