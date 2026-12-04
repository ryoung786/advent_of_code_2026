defmodule Mix.Tasks.Solve do
  @moduledoc "example: mix solve 12a OR mix solve 3"

  use Mix.Task

  def run([daypart | _] = _args) do
    {module, part} = parse(daypart)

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

  defp parse(arg) do
    [_, day, part] = Regex.run(~r/([0-9]+)([ab]?)/, arg)

    day = String.pad_leading(day, 2, "0")
    module = String.to_existing_atom("Elixir.Day#{day}")

    {module, part}
  end

  defp copy(term) do
    text =
      if is_binary(term), do: term, else: inspect(term, limit: :infinity, pretty: true)

    port = Port.open({:spawn, "pbcopy"}, [])
    true = Port.command(port, text)
    true = Port.close(port)

    term
  end
end
