defmodule Input do
  def to_str_list(str), do: str |> String.split("\n", trim: true)
  def to_int_list(str), do: str |> to_str_list() |> Enum.map(&String.to_integer/1)

  def read_file(f) do
    Path.join(:code.priv_dir(:aoc), f)
    |> File.read!()
    |> String.trim()
  end

  def list_to_string(lst) when is_list(lst) do
    lst
    |> Enum.map(&to_string/1)
    |> Enum.join("\n")
  end
end
