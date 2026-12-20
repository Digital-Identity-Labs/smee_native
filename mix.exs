defmodule SmeeNative.MixProject do
  use Mix.Project

  @version "0.1.0"

  def project do
    [
      app: :smee_native,
      version: @version,
      elixir: "~> 1.19",
      description:
        "Native XML processing functions for Smee",
      package: package(),
      name: "SmeeNative",
      source_url: "https://github.com/Digital-Identity-Labs/smee_native",
      build_embedded: Mix.env() == :prod,
      start_permanent: Mix.env() == :prod,
      test_coverage: [
        tool: ExCoveralls
      ],
      cli: cli(),
      docs: [
        main: "readme",
        logo: "logo.png",
        extras: ["README.md", "LICENSE", "CHANGELOG.md", "CODE_OF_CONDUCT.md"]
      ],
      deps: deps(),
      # Needed until issue fixed in Rambo
      compilers: Mix.compilers(),
      elixirc_paths: elixirc_paths(Mix.env())
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger]
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:rustler, ">= 0.0.0", optional: true},
      {:rustler_precompiled, "~> 0.10"},

      {:req, "~> 0.7", only: [:dev, :test], runtime: false},
      {:apex, "~> 1.2", only: [:dev, :test], runtime: false},
      {:credo, "~> 1.7", only: [:dev, :test], runtime: false},
      {:excoveralls, "~> 0.18", only: [:dev, :test]},
      {:benchee, "~> 1.3", only: [:dev, :test]},
      {:ex_doc, "~> 0.40", only: [:dev, :test], runtime: false},
      {:dialyxir, "~> 1.4", only: [:dev], runtime: false},
      {:doctor, "~> 0.21", only: :dev, runtime: false}
    ]
  end

  def cli do
    [
      preferred_envs: [
        coveralls: :test,
        "coveralls.detail": :test,
        "coveralls.post": :test,
        "coveralls.html": :test
      ]
    ]
  end

  defp package() do
    [
      files: [
        "lib",
        "priv/xml_schema",
        "logo.png",
        "README.md",
        "LICENSE",
        "CHANGELOG.md",
        "native/uppsala_xml_processor/.cargo",
        "native/uppsala_xml_processor/src",
        "native/uppsala_xml_processor/Cargo*",
        "checksum-*.exs",
        "mix.exs"],
      licenses: ["Apache-2.0"],
      links: %{
        "GitHub" => "https://github.com/Digital-Identity-Labs/smee_native"
      }
    ]
  end

  # Specifies which paths to compile per environment.
  defp elixirc_paths(:test), do: ["lib", "test/support/shared_tests", "priv"]
  defp elixirc_paths(_), do: ["lib", "priv"]
end
