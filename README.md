# SelectoNorthwind

`selecto_northwind` is a Phoenix demo app for the Selecto ecosystem, using the classic Northwind dataset to show generated data exploration UIs in action.

## Quick Start

Prerequisites:

- Elixir `~> 1.18`
- PostgreSQL 12+
- Node.js

Set up and run the app:

```bash
git clone <repo-url>
cd selecto_northwind
mix setup
mix phx.server
```

Then open:

- `http://localhost:4000` for the demo app
- `http://localhost:4000/tutorial` for the step-by-step tutorial

`mix setup` installs dependencies, creates the database, runs migrations, seeds Northwind data,
installs npm packages when `assets/package.json` is present, and builds assets.

## What You Get

The tutorial walks through generating Selecto domains and LiveViews over a realistic sample dataset, including:

- catalog data such as products, suppliers, categories, and tags
- sales data such as customers, orders, and shippers
- HR and geography relationships for more complex join patterns
- overlay-driven detail modals, saved filter sets, and saved view column presets
- LiveDashboard integration, saved_view_configs, and parameterized join validation

## Package versions

The tutorials add Selecto from Hex: `selecto ~> 0.4.8`,
`selecto_db_postgresql ~> 0.4.5`, `selecto_components ~> 0.4.9` and
`selecto_mix ~> 0.4.7`, the current releases. The app itself has no Selecto
dependency until you follow a tutorial, and it hosts no query API or Explorer
of its own.

The next Elixir release (0.5.0) is not yet on Hex. It folds Updato into
`selecto`, replaces `selecto_components` with `selecto_views`, and adds
`selecto_api` for the canonical Selecto API and `remote_query.explorer.v1`;
the tutorials move to it once those packages are published. Until then,
`selecto_test` and `selecto_example` show that stack from source.

## Useful Commands

```bash
mix phx.server
iex -S mix phx.server
mix test
mix precommit
mix ecto.reset
```
