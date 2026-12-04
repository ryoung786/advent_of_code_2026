defmodule Mix.Tasks.GetData do
  use Mix.Task
  @requirements ["app.config"]

  def run([day | _] = _args) do
    {:ok, _} = Application.ensure_all_started(:req)

    filename = (day |> String.pad_leading(2, "0")) <> ".input"

    headers = [cookie: "session=#{System.get_env("AOC_SESSION_KEY")}"]
    req = Req.new(base_url: "https://adventofcode.com", headers: headers)

    File.write!(
      Path.join([:code.priv_dir(:aoc), filename]),
      Req.get!(req, url: "/2026/day/#{day}/input").body
    )
  end
end
