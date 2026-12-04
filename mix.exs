defmodule Dataloader.Mixfile do
  use Mix.Project

  @source_url "https://github.com/absinthe-graphql/dataloader"
  @version "2.1.0"

  def project do
    [
      app: :dataloader,
      version: @version,
      elixir: "~> 1.17",
      start_permanent: Mix.env() == :prod,
      elixirc_paths: elixirc_paths(Mix.env()),
      package: package(),
      aliases: aliases(),
      deps: deps(),
      docs: docs(),
      dialyzer: [
        plt_core_path: "priv/plts",
        plt_add_apps: [:mix, :ecto, :ecto_sql, :opentelemetry_process_propagator],
        plt_add_deps: :apps_direct
      ]
    ]
  end

  def cli do
    [preferred_envs: [dialyzer: :test]]
  end

  defp package do
    [
      description: "Efficient batch loading in Elixir",
      files: ["lib", "mix.exs", "README*"],
      maintainers: ["Ben Wilson"],
      licenses: ["MIT"],
      links: %{
        Changelog: "https://hexdocs.pm/dataloader/changelog.html",
        GitHub: @source_url
      }
    ]
  end

  defp elixirc_paths(:test), do: ["lib", "test/support"]
  defp elixirc_paths(_), do: ["lib"]

  def application do
    [
      extra_applications: [:logger] ++ test_apps(Mix.env())
    ]
  end

  # TODO: After Elixir 1.8, optional dependencies will be automatically
  # included in `extra_applications`. So, it will be safe to remove this
  # section.
  #
  # See: https://github.com/elixir-lang/elixir/pull/8263
  defp test_apps(:test) do
    [:ecto_sql, :postgrex]
  end

  defp test_apps(_), do: []

  defp deps do
    [
      {:telemetry, "~> 1.0"},
      {:ecto, ">= 3.4.3 and < 4.0.0", optional: true},
      {:opentelemetry_process_propagator, "~> 0.3 or ~> 0.2.1", optional: true},
      {:ecto_sql, "~> 3.0", optional: true, only: :test},
      {:postgrex, "~> 0.14", only: :test, runtime: false},
      {:mox, "~> 1.0", only: :test},
      {:dialyxir, "~> 1.3.0", only: [:dev, :test], runtime: false},
      {:ex_doc, "~> 0.24", only: :dev, runtime: false},
      {:jason, "~> 1.0", only: [:dev, :test]},
      {:sobelow, "~> 0.14", only: [:dev, :test], runtime: false}
    ]
  end

  def docs do
    [
      extras: [
        "CHANGELOG.md",
        "README.md",
        "guides/telemetry.md"
      ],
      main: "readme",
      source_url: @source_url,
      source_ref: "v#{@version}"
    ]
  end

  defp aliases do
    [
      "ecto.setup": ["ecto.create", "ecto.migrate"],
      "ecto.reset": ["ecto.drop", "ecto.setup"],
      test: ["ecto.create --quiet", "ecto.migrate --quiet", "test"]
    ]
  end
end
