defmodule Day05 do
  @input Input.read_file("05.input")

  def a(input \\ @input) do
    btns = input |> String.split(" ", trim: true)
    presses = perm(btns, 3) ++ perm(btns, 2) ++ perm(btns, 1) ++ [[]]

    presses
    |> Enum.map(&eval(0, &1))
    |> Enum.uniq()
    |> Enum.sum()
  end

  def b(input \\ @input) do
    input
    |> String.split(" ", trim: true)
    |> p2(MapSet.new(), [0])
    |> Enum.uniq()
    |> Enum.sum()
  end

  def p2(_btns, seen, []), do: seen

  def p2(btns, seen, [disp | rest]) do
    if disp in seen do
      p2(btns, seen, rest)
    else
      next = Enum.map(btns, &eval_with_clamp(disp, &1))
      p2(btns, MapSet.put(seen, disp), next ++ rest)
    end
  end

  def test, do: "[9] [*9] [/2] [1->9] [oct] [bksp]"

  def eval_with_clamp(disp, btn) do
    val = eval(disp, [btn])
    if val > 9999, do: disp, else: val
  end

  def eval(display, []), do: display

  def eval(display, [btn | rest]) do
    val =
      case btn do
        "[2]" -> append(display, 2)
        "[8]" -> append(display, 8)
        "[9]" -> append(display, 9)
        "[*8]" -> display * 8
        "[*9]" -> display * 9
        "[oct]" -> octal(display)
        "[/2]" -> div(display, 2)
        "[1->9]" -> replace(display, "1", "9")
        "[0->9]" -> replace(display, "0", "9")
        "[bksp]" -> bksp(display)
      end

    eval(val, rest)
  end

  def append(display, n), do: String.to_integer("#{display}#{n}")
  def octal(display), do: display |> Integer.to_string(8) |> String.to_integer()
  def replace(disp, a, b), do: "#{disp}" |> String.replace(a, b) |> String.to_integer()

  def bksp(disp) do
    {new, _} = "#{disp}" |> String.split_at(-1)
    if new == "", do: 0, else: String.to_integer(new)
  end

  def perm(_, 0), do: [[]]

  def perm(list, k) do
    for item <- list, rest <- perm(list, k - 1), do: [item | rest]
  end
end
