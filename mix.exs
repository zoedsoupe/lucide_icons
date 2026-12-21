defmodule Lucideicons.MixProject do
  use Mix.Project

  @version "2.4.12"
  @github_url "https://github.com/zoedsoupe/lucide_icons"

  def project do
    [
      app: :lucide_icons,
      version: @version,
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      docs: docs(),
      description: description(),
      package: package(),
      source_url: @github_url
    ]
  end

  def application do
    [
      extra_applications: extra_applications(Mix.env())
    ]
  end

  defp extra_applications(env) when env in [:dev, :test] do
    [:inets, :ssl]
  end

  defp extra_applications(_), do: []

  defp deps do
    [
      {:phoenix_html, "~> 4.3"},
      {:phoenix_live_view, "~> 1.2"},
      {:ex_doc, "~> 0.40", only: :dev, runtime: false}
    ]
  end

  defp docs do
    [
      main: "Lucideicons",
      source_ref: "v#{@version}",
      source_url: @github_url,
      groups_for_modules: [LiveView: ~r/Lucideicons.LiveView/],
      nest_modules_by_prefix: [Lucideicons.LiveView],
      extras: ["README.md"]
    ]
  end

  defp description do
    """
    This package adds a convenient way of using Lucide
    with your Phoenix and Phoenix LiveView applications.

    Lucide is "An open source icon library for displaying
    icons and symbols in digital and non-digital projects.
    It consists of 850+ Vector (svg) files", and is a fork
    of Feather Icons.
    """
  end

  defp package do
    %{
      files:
        ~w(lib/lucide_icons lib/lucide_icons.ex priv .formatter.exs mix.exs README.md LICENSE),
      licenses: ["BSD-3-Clause"],
      links: %{
        "GitHub" => @github_url,
        "Sponsor" => "https://github.com/sponsors/zoedsoupe"
      }
    }
  end
end
