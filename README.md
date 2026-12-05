# SchemaPilot demo migrations

Three small services, each with a PostgreSQL schema and one open pull request that changes it.

Every pull request here is **unsafe on purpose**. They are fixtures for [SchemaPilot](https://github.com/bagusardin25/Schemapilot), which audits a migration together with the queries it has to serve, replays both in a throwaway PostgreSQL sandbox and rewrites the migration into a zero-downtime patch.

## Try it

1. Open the [SchemaPilot playground](https://schemapilot-seven.vercel.app/playground).
2. Choose **Import a pull request** and paste one of the URLs below.
3. Run the audit.

| Pull request | Service | What the migration does |
| --- | --- | --- |
| [#1](https://github.com/bagusardin25/schemapilot-demo-migrations1/pull/1) | `checkout-api` | Adds a `NOT NULL` column, a `CHECK` constraint and a plain `CREATE INDEX` to the busy `orders` table |
| [#2](https://github.com/bagusardin25/schemapilot-demo-migrations1/pull/2) | `telemetry-core` | Adds four single-purpose indexes to the write-heavy `telemetry_events` table |
| [#3](https://github.com/bagusardin25/schemapilot-demo-migrations1/pull/3) | `ledger-service` | Changes `ledger_entries.amount` from `INTEGER` to `NUMERIC(18,2)` in place and adds a `CHECK` constraint |

## Layout

```
<service>/db/schema.sql               the schema currently in production
<service>/db/migrations/NNNN_*.sql    forward migrations, applied in order
<service>/queries/*.sql               the hot queries a change has to keep fast
```

SchemaPilot reads a pull request like this:

- **Migration:** the `.sql` files the pull request adds under `db/migrations/`.
- **Schema before the change:** `db/schema.sql` at the pull request's base commit.
- **Workload:** the `.sql` files the pull request adds under `queries/`. A comment such as `-- [READ Q1] label` or `-- [WRITE W1] label` names a statement.

The pull requests stay open so the import always has something to read. Nothing here is meant to be merged.
