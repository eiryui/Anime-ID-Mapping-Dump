# Admin guide

How to set up the dump workflows in this repo. The workflows only read from the database; they never write to it.

```
mapping project --writes--> PostgreSQL --read by--> GitHub Actions (this repo)
                                                         |
                          Releases (dumps)  <--  Weekly / Manual
                          README stats      <--  Status (reads the latest release)
                          sample/sample.sql <--  Sample dump
```

Set things up in this order: database, secrets, variables, first dump.

## 1. Database

Any PostgreSQL server that GitHub runners can reach works. The workflows dump the whole `public` schema, whatever tables it has. Nothing is hardcoded except the schema name.

Run your mapping project at least once first so the tables have rows, otherwise the first release is empty.

## 2. Secrets

**Settings > Secrets and variables > Actions > Secrets**:

| Secret | Required | What |
|---|---|---|
| `DATABASE_URL` | yes | Connection string, for example `postgresql://user:password@host:5432/dbname` |

GitHub runners only have IPv4. If the database host is IPv6 only (Supabase's direct connection, for example), use the provider's session pooler string on port 5432. A transaction pooler (usually port 6543) does not work with `pg_dump`.

For least privilege, give the workflows a read-only role and use its string:

```sql
CREATE ROLE dumper LOGIN PASSWORD 'change-me';
GRANT USAGE ON SCHEMA public TO dumper;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO dumper;
```

Check that your first dump succeeds with this role before relying on it.

## 3. Variables

**Settings > Secrets and variables > Actions > Variables** tab (not Secrets). All are optional:

| Name | Default | What |
|---|---|---|
| `EXCLUDE_TABLES` | none | Comma-separated tables in `public` to leave out of every file, e.g. `jobs,api_keys`. Use this for anything private |
| `MAIN_TABLE` | the public table with the most rows | The table shown in the README stats and in `sample/sample.sql`. Set it if the guess is wrong |
| `ID_COLUMN` | first primary-key column of the main table, else `id` | ID column of the main table (stats range and sample ordering) |
| `SORT_COLUMN` | none | If set, the sample shows the rows with the highest value first. Without it, lowest ID first |
| `SAMPLE_SIZE` | `20` | Rows in `sample/sample.sql` |
| `KEEP_WEEKLY` | `0` (keep all) | Keep only the newest N weekly releases. Manual releases are never pruned |
| `PG_VERSION` | `18` | pg_dump client version. Must be equal to or newer than the server |

Release files are named after the repo: a repo called `Anime-ID-Mapping-Dump` produces `anime-id-mapping-dump-weekly-2026-12-05.dump`.

## 4. First dump

1. Run **DB-Dump - Manual** from the Actions tab.
2. After it succeeds, **DB-Dump - Status** and **DB-Dump - Sample dump** run on their own. Check that the README stats block filled in and `sample/sample.sql` exists.
3. From then on the Saturday schedule takes over and does not depend on manual runs.

## Workflows

| Workflow | Trigger | Does |
|---|---|---|
| Weekly | cron, Saturday 00:00 UTC | Dump, then release `weekly-YYYY-MM-DD` |
| Manual | Run workflow button | Dump, then release `manual-YYYY-MM-DD-HHMM`. Separate from Weekly, so it never resets or skips the schedule |
| `_dump.yml` | called by the two above | Shared logic: dumps PostgreSQL (`.dump` and `.sql`), exports SQLite and DuckDB, checks row counts, writes release notes, creates the release, prunes |
| Status | after any dump | Updates the README stats block from the latest release. No scheduled check |
| Sample dump | after Weekly or Manual, or its own button | Commits `sample/sample.sql`: main table definition plus the sample rows |

Weekly and Manual share a concurrency group, so overlapping runs queue instead of colliding.

### What a dump produces

All plain, uncompressed files. Nothing is zipped or encrypted.

| Format | File | How it is made |
|---|---|---|
| PostgreSQL | `<name>-<tag>.dump` | `pg_dump --format=custom --compress=0`, schema `public`, `--no-owner` |
| PostgreSQL, plain SQL | `<name>-<tag>.sql` | `pg_restore --no-owner` from the `.dump`, so it matches it exactly |
| SQLite | `<name>-<tag>.sqlite` | `export-formats.py`, data only |
| DuckDB | `<name>-<tag>.duckdb` | `export-formats.py`, data only, tables in the `public` schema |

Plus `MANIFEST-<tag>.json`, `STATS-<tag>.json` (the README numbers) and `SHA256SUMS-<tag>.txt`.

The SQLite and DuckDB files are written in one read-only transaction, so they match each other exactly. The `.dump` is taken a moment earlier. The workflow then counts rows in every file and writes the manifest. If SQLite or DuckDB counts differ from Postgres, the run fails and nothing is released. A difference in the `.dump` only raises a warning and `all_match: false` (your mapping project writing during the dump can cause it). Each file must stay under GitHub's 2 GB release asset limit and the workflow warns if one does not. The `.sql` and `.duckdb` are the largest, so they are the first to drop if a release gets too big.

## Private data

The default assumes the database only holds public data. Everything in `public` is dumped, and the release files, `sample/sample.sql` and the README stats are public in a public repo. List private tables in `EXCLUDE_TABLES`, or keep them in another schema. If a table has private columns, put a public view in front of it or move it out of `public`, because the dump takes whole tables.

## Troubleshooting

| Symptom | Likely cause | Fix |
|---|---|---|
| Dump fails with "Network is unreachable" or a connection timeout | IPv6-only connection string | Use an IPv4 or session pooler string on port 5432 |
| `server version mismatch` from pg_dump | The client on PATH is older than the server (the runner ships PostgreSQL 16) | The workflows already put `/usr/lib/postgresql/$PG_VERSION/bin` first. If your server is newer than 18, raise `PG_VERSION` |
| 403 "Resource not accessible by integration" | Org or enterprise sets workflow permissions to read-only | The workflows request their own permissions, so first try re-running. If it persists, an org owner sets Org settings > Actions > General > Workflow permissions to read and write |
| README or `sample/sample.sql` not updating, only a warning in the log | Branch protection or a ruleset blocks the bot push | Exempt `github-actions[bot]` or allow it to bypass |
| README stats show the wrong table | `MAIN_TABLE` not set and the guess was wrong | Set `MAIN_TABLE` |
| Stats show `n/a` for the ID range or size | The release has no `STATS` file, or `ID_COLUMN` names a column the main table does not have | Run **Manual** once, after fixing or removing `ID_COLUMN` |
| Sample workflow fails with `column "..." does not exist` | `ID_COLUMN` or `SORT_COLUMN` is set to a column the main table does not have, or the variable was added under Secrets instead of Variables | Fix the variable, or remove `ID_COLUMN` to auto-detect |
| Release has far fewer rows than the previous one | The mapping project was reset or points at a different database | Check the row counts, delete the bad release and re-run Manual once the data is right |
| Release upload fails on a large file | Over the 2 GB asset limit | Drop the file that is too big (for example the `.duckdb`) from `_dump.yml` |

## Gotchas

- Scheduled runs can start several minutes late and run from the default branch only.
- GitHub pauses scheduled workflows after 60 days without repo activity in public repos. A commit, or re-enabling the workflows in the Actions tab, fixes it.
- A dump is only the `public` schema: no other schemas, extensions' own data, roles or server settings.
- To change the Saturday schedule, edit the cron line in `weekly-dump.yml` and the next-Saturday logic in `_dump.yml` and `status.yml`.

## Files

```
.github/
  ADMIN.md              This file
  workflows/
    weekly-dump.yml     Saturday cron
    manual-dump.yml     Manual button
    _dump.yml           Shared dump and release logic
    status.yml          Stats and README block
    sample-dump.yml     Commits sample/sample.sql
  scripts/
    build-manifest.py   Row counts and MANIFEST
    export-formats.py   SQLite and DuckDB exports
    resolve-table.sh    Picks the main table for stats and sample
    resolve-id-column.sh  Picks the ID column of the main table
sample/sample.sql       Main table definition and sample rows (generated)
SETUP.md                Public guide: using the dumps
```
