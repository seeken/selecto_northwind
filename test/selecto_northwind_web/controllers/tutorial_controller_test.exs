defmodule SelectoNorthwindWeb.TutorialControllerTest do
  use SelectoNorthwindWeb.ConnCase

  test "GET /tutorial links to the Postgrex tutorial", %{conn: conn} do
    conn = get(conn, ~p"/tutorial")
    response = html_response(conn, 200)

    assert response =~ ~s(href="/tutorial/postgrex")

    assert response =~
             ~s({:selecto, github: "seeken/selecto", ref: "a9353833a489a74c44ae92f626fd2d3f11b1576f", override: true})

    assert response =~
             ~s({:selecto_db_postgresql, github: "seeken/selecto_db_postgresql", ref: "c6e763c99871e5cc2239997e17025556ae9db8b4"})

    assert response =~ ~s({:selecto_components, "~> 0.4.9"})

    assert response =~
             ~s({:selecto_mix, github: "seeken/selecto_mix", ref: "986c464a4d9caeb3ae0d85fba48879216401b14c", only: [:dev, :test]})

    assert response =~
             ~s({:selecto_views, github: "seeken/selecto_views", ref: "03008eb20c393417282840ab5444c2b71e65c0b6"})

    refute response =~ ~s({:selecto_mix, "~> 0.4.7")
    assert response =~ "config :selecto, default_adapter: SelectoDBPostgreSQL.Adapter"
    assert response =~ "config :selecto_northwind, :selecto_adapter, SelectoDBPostgreSQL.Adapter"

    assert response =~
             "mix selecto.views.integrate\nmix selecto.components.integrate\nmix assets.setup\nmix assets.build"

    assert response =~
             "Selecto.configure!(Repo, adapter: SelectoDBPostgreSQL.Adapter)"

    refute response =~ "Selecto.configure!(Repo)"
  end

  test "GET /tutorial/postgrex renders the non-Ecto walkthrough", %{conn: conn} do
    conn = get(conn, ~p"/tutorial/postgrex")
    response = html_response(conn, 200)

    assert response =~ "Selecto without Ecto Schemas"
    assert response =~ "mix selecto.gen.domain"
    assert response =~ "mix selecto.setup"
    refute response =~ "--saved-views"
    refute response =~ "--sql-dir priv/sql"

    assert response =~
             ~s({:selecto, github: "seeken/selecto", ref: "a9353833a489a74c44ae92f626fd2d3f11b1576f", override: true})

    assert response =~
             ~s({:selecto_db_postgresql, github: "seeken/selecto_db_postgresql", ref: "c6e763c99871e5cc2239997e17025556ae9db8b4"})

    assert response =~ ~s({:selecto_components, "~> 0.4.9"})

    assert response =~
             ~s({:selecto_mix, github: "seeken/selecto_mix", ref: "986c464a4d9caeb3ae0d85fba48879216401b14c", only: [:dev, :test]})

    assert response =~
             ~s({:selecto_views, github: "seeken/selecto_views", ref: "03008eb20c393417282840ab5444c2b71e65c0b6"})

    refute response =~ ~s({:selecto_mix, "~> 0.4.7")
    assert response =~ "config :selecto, default_adapter: SelectoDBPostgreSQL.Adapter"

    assert response =~
             "mix selecto.views.integrate\nmix selecto.components.integrate\nmix assets.setup\nmix assets.build"

    assert response =~
             "Selecto.configure!(domain, SelectoNorthwind.Database, adapter: SelectoDBPostgreSQL.Adapter)"

    refute response =~ "Selecto.configure!(domain, SelectoNorthwind.Database)"
    refute response =~ "selecto_postgrex_mix"
  end

  for path <- ["/tutorial", "/tutorial/postgrex"] do
    test "GET #{path} keeps examples compatible with the generated Explorer host", %{conn: conn} do
      document =
        conn
        |> get(unquote(path))
        |> html_response(200)
        |> LazyHTML.from_document()

      examples = document |> LazyHTML.query("pre code") |> LazyHTML.text()

      for legacy_wiring <- [
            "get_initial_state(",
            "get_view_names(",
            "filter_sets_adapter:",
            "saved_view_module:",
            "saved_view_config_module:",
            "--saved-views",
            "--enable-modal"
          ] do
        refute examples =~ legacy_wiring,
               "#{unquote(path)} still requires unsupported host wiring: #{legacy_wiring}"
      end
    end
  end

  test "GET /tutorial configures Explorer defaults using generated host assigns", %{conn: conn} do
    document = conn |> get(~p"/tutorial") |> html_response(200) |> LazyHTML.from_document()
    template = document |> LazyHTML.query("#explorer-template code") |> LazyHTML.text()

    assert template =~ "module={SelectoViews.Explorer}"
    assert template =~ ~s(id="product-explorer")
    assert template =~ "selecto={@selecto}"
    assert template =~ "params={@params}"
    assert template =~ ~s(default_fields: ["id", "product_name", "unit_price"])
    assert template =~ "default_limit: 25"
    assert template =~ "query_params: true"

    assigns = Regex.scan(~r/@([a-z_]+)/, template, capture: :all_but_first) |> List.flatten()
    assert Enum.sort(Enum.uniq(assigns)) == ["flash", "params", "selecto"]

    sharing = document |> LazyHTML.query("#step-4") |> LazyHTML.text()
    assert sharing =~ "Permalink"
    assert sharing =~ "bookmark"
  end
end
