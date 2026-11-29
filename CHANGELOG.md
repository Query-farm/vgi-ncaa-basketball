# Changelog

All notable changes to this project are documented here.

## 0.3.1 (2026-11-29)

- Docker image: the `vgi` user gets a writable home (`/home/vgi`, `HOME` set explicitly) instead of
  the root-owned `/app`. The worker writes state under `$HOME/.local`, so every query in the
  published image failed with `PermissionError: '/app/.local'` (Orchard hosted mode included).
  The image still runs as the non-root `vgi` user.

## 0.3.0 (2026-11-25)

- Speaks VGI protocol 3.4: require vgi-python `>=0.55.2,<0.56`; uv.lock re-locked. This release
  needs Haybarn 2.0.1 (or stock DuckDB 2.0 with `INSTALL vgi FROM query_farm`): Haybarn 2.0.0
  loads a 3.3 `vgi` extension that cannot attach it.
- SQL tests run on haybarn-unittest 2.0.1rc3 (CI and Makefile).
- New `serve` extra (`vgi-python[http,oauth]`); the Docker image installs it, so the image runs in
  Orchard hosted mode (`VGI_ORCHARD_HOSTED=1` with VGI_JWT_ISSUER, VGI_JWT_AUDIENCE,
  VGI_JWT_JWKS_URI and VGI_SIGNING_KEY). The Docker HEALTHCHECK uses `HEAD /health`, which
  stays anonymous in hosted mode.

## 0.2.2 (2026-11-16)

- Require vgi-python `>=0.52.2,<0.53`; uv.lock re-locked.
- Move to Python 3.14: `requires-python >=3.14`, CI, the Docker image and lint tooling target 3.14.
- CI runs the SQL tests through the starter's `ci/run-integration.sh` over stdio, launch and HTTP.

## [Unreleased]

## [0.2.1]

- Docs link to ESPN college basketball, NCAA.com, ncaa-api and ESPN's terms: the
  catalog's documentation gains a Sources and references section (vgi-lint
  VGI183).
- Add composed example queries that combine two of the worker's functions:
  `team_schedule` with `standings`, `play_by_play` with `box_score`,
  `stat_leaders` with `net_rankings`, and `bracket` with `rankings`. Each sits on
  the driving function and in the schema-level examples; the README gains the
  play-by-play/box-score one.
- Fix example descriptions that showed unresolved `{game}` placeholders
  (box_score, team_box_score and play_by_play).
- Retry ncaa-api's CDN-shield HTTP 428 (sent under request bursts) with a
  2-second-and-up backoff instead of failing the query; ESPN 428s still fail.

## [0.2.0]

- Port to VGI protocol 3.3 (vgi-python 0.51). Requires the current VGI DuckDB
  extension; 3.2 extensions are incompatible. No SQL surface changes.

## [0.1.0]

- Initial release on VGI protocol 3.2 (vgi-python 0.50) with vgi-lint-check 2.2.0.
- `mens` and `womens` schemas for NCAA Division I basketball with identical
  surfaces: current polls, standings, scoreboard, player statistics, teams,
  conferences and NET rankings as tables, plus historical polls, standings by
  season and conference, scoreboards by date, team schedules and rosters,
  season player statistics, box scores, play-by-play, official NCAA stat
  leaders and tournament brackets as table functions.
- ESPN's public site, core and common endpoints as the primary source; the
  ncaa-api proxy of ncaa.com (configurable base URL, optional access key) for
  NET rankings, official stat leaders and brackets.
- One HTTP chokepoint with timeouts, bounded retries for 429/5xx that honor
  `Retry-After`, a total query deadline, a concurrency bound, ncaa-api request
  spacing, and an in-process TTL cache.
- Typed Arrow schemas with column comments, discovery metadata, agent test
  tasks graded by `check_sql`, and hermetic Haybarn end-to-end coverage.
