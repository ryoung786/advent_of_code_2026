defmodule Day01 do
  @input Input.read_file("01.input")

  def a do
    @input
    |> Input.to_int_list()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_k, v} -> v end, :desc)
    |> Enum.take(3)
    |> Enum.product_by(fn {k, _} -> k end)
  end

  def b do
    @input
    |> Input.to_int_list()
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_k, v} -> v end, :asc)
    |> Enum.take(3)
    |> Enum.product_by(fn {k, _} -> k end)
  end
end
