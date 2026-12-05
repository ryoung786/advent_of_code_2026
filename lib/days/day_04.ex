defmodule Day04 do
  @input Input.read_file("04.input")

  def a(input \\ @input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.sum_by(&fewest_instructions_regex/1)
  end

  def b(input \\ @input) do
    input |> String.replace("\n", "") |> fewest_instructions_take_every()
  end

  def fewest_instructions_regex(barcode) do
    pool = barcode |> String.replace("?", "") |> String.graphemes() |> Enum.uniq()
    pool = if pool == [], do: ["r"], else: pool
    re = ("^" <> String.replace(barcode, "?", ".") <> ".*$") |> Regex.compile!()

    fewest_instructions_regex(barcode, re, pool, [""])
  end

  def fewest_instructions_regex(barcode, re, pool, [test | q]) do
    test_len = test |> String.length() |> max(1)
    n = div(String.length(barcode), test_len) + 1

    if Regex.match?(re, Enum.join(for _ <- 1..n, do: test)) do
      String.length(test)
    else
      ch = String.at(barcode, String.length(test))

      next =
        if ch == "?",
          do: Enum.map(pool, fn ch2 -> test <> ch2 end),
          else: [test <> ch]

      fewest_instructions_regex(barcode, re, pool, q ++ next)
    end
  end

  def fewest_instructions_take_every(barcode, seq_len \\ 1) do
    uniq_char_count = fn n ->
      barcode
      |> String.graphemes()
      |> Enum.drop(n - 1)
      |> Enum.take_every(seq_len)
      |> Enum.uniq()
      |> Enum.reject(fn c -> c == "?" end)
      |> Enum.count()
    end

    if Enum.all?(1..seq_len, &(uniq_char_count.(&1) <= 1)),
      do: seq_len,
      else: fewest_instructions_take_every(barcode, seq_len + 1)
  end

  def test do
    """
    rgbrgbrgbr
    ?rv
    o??v???y
    ??bg?v??
    ??b?????
    ???
    """
  end

  def test2 do
    """
    rro??
    ?g
    ?g???
    ??r?????
    ??g?
    ??
    yy?v?o
    ???v
    b?g??
    ?y??v?or
    ????r?o
    ??
    ?????
    ?r??v?r
    """
  end
end
