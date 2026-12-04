defmodule Mix.Tasks.Solve do
  use Mix.Task

  def run([daypart | _] = _args) do
    {day, part} = daypart |> String.graphemes() |> Enum.split(-1)
    day = Enum.join(day) |> String.to_integer()
    part = Enum.join(part)

    module = get_module(day)

    case part do
      "a" ->
        module.a() |> copy() |> IO.inspect(label: "Part one")

      "b" ->
        module.b() |> copy() |> IO.inspect(label: "Part two")

      _ ->
        module.a() |> IO.inspect(label: "Part one")
        module.b() |> IO.inspect(label: "Part two")
    end
  end

  defp get_module(day) do
    day = String.pad_leading("#{day}", 2, "0")
    String.to_existing_atom("Elixir.Day#{day}")
  end

  defp copy(term) do
    text =
      if is_binary(term) do
        term
      else
        inspect(term, limit: :infinity, pretty: true)
      end

    port = Port.open({:spawn, "pbcopy"}, [])
    true = Port.command(port, text)
    true = Port.close(port)

    term
  end
end
