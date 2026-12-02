defmodule ISBN.Mixfile do
  use Mix.Project

  def project do
    [app: :isbn,
     version: "0.2.0",
     elixir: "~> 1.16",
     build_embedded: Mix.env == :prod,
     start_permanent: Mix.env == :prod,
     deps: deps(),
     description: "A package to check valid ISBNs",
     package: package(),
    ]
  end

  def application do
    [extra_applications: [:logger]]
  end

  defp deps do
    [
      {:ex_doc, "~> 0.40", only: :dev, runtime: false},
    ]
  end

  defp package do
    [
      name: :isbn,
      files: ["lib", "mix.exs"],
      maintainers: ["Nithin Bekal"],
      licenses: ["MIT"],
      links: %{"Github" => "https://github.com/nithinbekal/isbn"},
    ]
  end
end
