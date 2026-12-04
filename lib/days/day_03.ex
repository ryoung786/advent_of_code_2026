defmodule Day03 do
  @input Input.read_file("03.input")

  def a(input \\ @input) do
    grid = to_grid(input)
    trees = tree_locations(grid)

    Enum.sum_by(trees, fn {x, y} ->
      count_squares({x, y}, grid, trees)
    end)
  end

  def b(input \\ @input) do
    grid = to_grid(input)
    trees = tree_locations(grid)

    Enum.sum_by(trees, fn {x, y} ->
      count_squares_2({x, y}, grid, trees)
    end)
  end

  def count_squares({x, y}, grid, trees) do
    trees
    |> Enum.filter(fn {x2, y2} -> y2 == y && x2 > x end)
    |> Enum.count(fn {x2, _} ->
      size = x2 - x
      grid[{x, y + size}] == "#" && grid[{x + size, y + size}] == "#"
    end)
  end

  def count_squares_2({x, y}, grid, trees) do
    trees
    |> Enum.filter(fn {x2, y2} -> y2 >= y && x2 > x end)
    |> Enum.count(fn {x2, y2} ->
      {dx, dy} = {x2 - x, y2 - y}

      grid[{x - dy, y + dx}] == "#" &&
        grid[{x2 - dy, y2 + dx}] == "#"
    end)
  end

  def to_grid(str) do
    str
    |> String.split("\n")
    |> Enum.map(&String.graphemes/1)
    |> Enum.with_index()
    |> Enum.reduce(%{}, fn {row, y}, grid ->
      row
      |> Enum.with_index()
      |> Enum.reduce(grid, fn {ch, x}, grid ->
        Map.put(grid, {x, y}, ch)
      end)
    end)
  end

  def tree_locations(grid) do
    grid
    |> Enum.filter(fn {_, v} -> v == "#" end)
    |> Enum.map(fn {k, _} -> k end)
  end
end
