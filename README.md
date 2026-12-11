# Anime-ID-Mapping-Dump

Weekly dumps of the anime ID mapping database as PostgreSQL, SQLite and DuckDB files, published as GitHub Releases.

<!-- STATS:START -->
| | |
|---|---|
| Database | offline (last known values) |
| Main table | `mapping` |
| Rows in main table | 17,162 |
| ID range | 1 to 20576 |
| Tables dumped | 7 |
| Database size | 558.6 MB |
| Latest release | [manual-2026-12-11-0114](https://github.com/eiryui/Anime-ID-Mapping-Dump/releases/tag/manual-2026-12-11-0114) |
| Next dump | 2026-12-12 00:00 UTC |
<!-- STATS:END -->

Using the dumps: [SETUP.md](SETUP.md) covers picking a file and loading it into PostgreSQL, SQLite or DuckDB.

Maintainers: [.github/ADMIN.md](.github/ADMIN.md) (workflow setup, owners only).

## License

**Data** Anime-ID-Mapping-Dump: [ODbL v1.0](LICENSE-DATA). Contents are
compiled from third-party sources and remain subject to their own terms.
If you redistribute or build on this database, you must credit this project and
the sources below, and share your derived database under ODbL.

**Code** (workflows and scripts in this repo): [WTFPL](LICENSE).

Sources: AniDB, Anime-Lists/anime-lists, Fribb/anime-lists,
anime-and-manga/lists, manami-project and cedya77 anime-offline-database,
AniList, TheTVDB, TMDB and api.ani.zip.

This product uses the TMDB API but is not endorsed or certified by TMDB.
