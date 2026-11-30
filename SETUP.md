# Anime-ID-Mapping-Dump

Weekly and manual snapshots of the mapping database, published as GitHub Releases in three formats: PostgreSQL, SQLite and DuckDB. Download one and load it into the database you already use.

## Pick a file

Open the repo's **Releases** page. Weekly dumps are tagged `weekly-YYYY-MM-DD`, manual ones `manual-YYYY-MM-DD-HHMM`. The newest release is at the top; its notes list every file, the row-count check and when the next scheduled dump is due. To look at the structure first, `sample/sample.sql` in the repo has the main table definition and a few rows.

| File | Use it when |
|---|---|
| `*.dump` | **PostgreSQL.** pg_dump custom format, restored with `pg_restore`. Includes table definitions and indexes. Can restore single tables. Pick this by default |
| `*.sql` | **PostgreSQL, plain SQL.** Same content as the `.dump` as a text file for `psql`, or to process with other tools |
| `*.sqlite` | **SQLite.** One file you can open directly. Arrays and JSON are stored as JSON text, dates as ISO text. Data only |
| `*.duckdb` | **DuckDB.** One file for analytics. Keeps real types, tables live in the `public` schema. Data only |
| `MANIFEST-<tag>.json` | Row counts of every table in Postgres and in each file, plus an overall `all_match` flag |
| `SHA256SUMS-<tag>.txt` | Verify a download with `sha256sum -c` |

## Download and verify

```bash
TAG=<release tag>      # for example the newest one on the Releases page
gh release download "$TAG" -R <owner>/<repo> -p '*.sqlite' -p 'SHA256SUMS*' -p 'MANIFEST*'
sha256sum -c --ignore-missing SHA256SUMS-$TAG.txt
```

Swap `'*.sqlite'` for the pattern of the file you want. Without the GitHub CLI, download from the Releases page in the browser.

## Load it

**PostgreSQL** (use PostgreSQL 18 client tools or newer, older `pg_restore` can refuse a newer archive):

```bash
createdb mapping
pg_restore --no-owner --no-privileges -d mapping <name>-<tag>.dump
# or plain SQL (an error "schema public already exists" is harmless, the data still loads)
psql mapping -f <name>-<tag>.sql
```

Hosted PostgreSQL (Supabase, Neon, Railway, Render, ...): use the service's connection string, add `?sslmode=require`, and run the same `pg_restore`.

**SQLite**

```bash
sqlite3 <name>-<tag>.sqlite ".tables"
```

```python
import sqlite3
con = sqlite3.connect("<name>-<tag>.sqlite")
print(con.execute("select name from sqlite_master where type = 'table'").fetchall())
```

**DuckDB**

```bash
duckdb <name>-<tag>.duckdb "show all tables;"
```

```python
import duckdb
con = duckdb.connect("<name>-<tag>.duckdb", read_only=True)
print(con.sql("show all tables"))
```

## Table structure only

Make it from the `.dump`:

```bash
pg_restore --no-owner --schema-only -f schema.sql <name>-<tag>.dump
```
