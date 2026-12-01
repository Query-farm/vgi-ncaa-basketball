<p align="center">
  <a href="https://query.farm">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://query.farm/media-kit/logo/wordmark-dark.svg">
      <img src="https://query.farm/media-kit/logo/wordmark-light.svg" alt="Query.Farm" width="300">
    </picture>
  </a>
</p>

<h1 align="center">NCAA Division I Basketball in DuckDB</h1>

<p align="center">
  <a href="https://github.com/Query-farm/vgi-ncaa-basketball/actions/workflows/ci.yml"><img src="https://github.com/Query-farm/vgi-ncaa-basketball/actions/workflows/ci.yml/badge.svg?branch=main" alt="CI"></a>
  <a href="https://github.com/Query-farm/vgi-ncaa-basketball/releases/latest"><img src="https://img.shields.io/github/v/release/Query-farm/vgi-ncaa-basketball?sort=semver&color=45632F" alt="Latest release"></a>
  <a href="https://query.farm/products/orchard/connectors/ncaa-basketball/"><img src="https://img.shields.io/badge/docs-Orchard-D9A441" alt="Documentation on Orchard"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue" alt="License: MIT"></a>
  <a href="https://query.farm/vgi/"><img src="https://query.farm/media-kit/shields/vgi-worker.svg" alt="vgi worker: query.farm" height="20"></a>
</p>

<p align="center"><b>vgi-ncaa-basketball</b> · a <a href="https://query.farm/vgi/">VGI</a> worker by <a href="https://query.farm">Query.Farm</a></p>

NCAA Division I men's and women's college basketball as ordinary DuckDB tables: polls,
standings, scores, player stats and box scores, fetched on demand from ESPN's public college
basketball endpoints and, for official NCAA rankings, leaderboards and brackets, from the
[ncaa-api](https://github.com/henrygd/ncaa-api) proxy of ncaa.com. It needs no credentials and
does not rehost or persist any dataset. This project is not affiliated with, endorsed by, or
sponsored by the NCAA, ESPN or ncaa.com; your use must comply with the upstream providers' terms.

<p align="center">
  <a href="https://query.farm/products/orchard/connectors/ncaa-basketball/">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="https://query.farm/media-kit/products/orchard/orchard-banner-dark.png">
      <img src="https://query.farm/media-kit/products/orchard/orchard-banner-light.png" alt="Documentation and hosting on Orchard: every function and table with runnable examples; run it yourself or let Query.Farm host it" width="640">
    </picture>
  </a>
</p>

## Quick start

```sql
SET allow_extension_repositories = 'allowed';

CREATE EXTENSION REPOSITORY IF NOT EXISTS query_farm
    WITH PREFIX 'https://duckdb-extensions.query.farm';

INSTALL vgi FROM query_farm;
LOAD vgi FROM query_farm;

ATTACH 'ncaa_basketball' AS ncaa_basketball (
  TYPE vgi,
  LOCATION 'uvx --from git+https://github.com/Query-farm/vgi-ncaa-basketball@v0.3.1 vgi-ncaa-basketball'
);

-- Current men's standings cover more than 300 Division I teams.
SELECT count(*) > 300 AS populated
FROM ncaa_basketball.mens.current_standings;

-- Current women's standings cover more than 300 Division I teams.
SELECT count(*) > 300 AS populated
FROM ncaa_basketball.womens.current_standings;

-- Michigan won the 2026 men's national championship game.
SELECT winner FROM ncaa_basketball.mens.bracket(2026) WHERE round_number = 7;
```

## Documentation

- **[Orchard: NCAA Division I Basketball](https://query.farm/products/orchard/connectors/ncaa-basketball/)**: every function and table, with examples you can run, and setup for each way to run the worker (release binary, signed Docker image, or your own server).
- [Catalog reference](https://query.farm/products/orchard/connectors/ncaa-basketball/#catalog): the full list of functions and tables with their arguments and columns.
- [Executed notebooks](notebooks/README.md): worked analyses using the published worker.
- [What is VGI?](https://query.farm/vgi/): the protocol that connects workers like this one to DuckDB.

<p align="center">
  <a href="https://query.farm/vgi/"><img src="https://query.farm/media-kit/products/vgi/vgi-logo.png" alt="VGI: Vector Gateway Interface" width="160"></a>
</p>

## Development

```sh
make check   # everything CI runs: lint, unit tests, SQL tests, metadata lint
```

## License

MIT, see [LICENSE](LICENSE). Written by [Query.Farm](https://query.farm).

Copyright 2026 Query Farm LLC - https://query.farm
