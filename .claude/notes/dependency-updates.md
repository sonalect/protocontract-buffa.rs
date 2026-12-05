# Dependency updates

Renovate (the Mend Renovate App) opens the update pull requests, CI tests
them, the owner merges. No automerge (owner, 4 December 2026). The scheme
follows `sonalect/serde_markdown`.

## Pieces

- `.github/renovate.json5`: what Renovate tracks, the groups, the schedule,
  the 2-day quarantine (`dependency-quarantine.md`).
- `.github/workflows/ci.yml`: `mise run gate` and the minimum Rust version
  on Linux, on every pull request and on main. `release.yml` still runs the
  gate on all five platforms for a tag.
- `.github/workflows/renovate-fixup.yml`: on a `renovate/` branch, writes
  the mise checksums (`.github/scripts/mise-checksums.sh`), runs
  `mise lock` and `mise run generate`, and pushes what changed with the
  secret `REPIN_TOKEN` (fine-grained token on this repository: Contents and
  Workflows, read and write).
- Dependabot alerts are on; Renovate opens security updates from them
  outside the schedule, after the same 2 days.

## What is tracked

| What | Files | Source |
| - | - | - |
| crates | `Cargo.lock` within the `Cargo.toml` range; `Cargo.toml` only for a version out of it | crates.io |
| transitive crates, weekly | `Cargo.lock` | crates.io |
| `buffa`, `connect`, `protovalidate` (grouped) | the crates and the protoc plugins in `mise.toml` | crates.io, GitHub releases |
| the other tools | `mise.toml` | mise manager; `http:protovalidate` by a regex manager |
| `mise` | `MISE_VERSION` and the checksums in the workflows | GitHub releases |
| `Rust toolchain` | `rust-toolchain.toml`, the plugin's `rust-version` | Rust releases |
| `GitHub Actions` | `.github/workflows/*.yml`, pinned by digest, and the runner labels | GitHub |

## By hand

- `rust-version` of the workspace (the minimum a consumer needs).
- A breaking update: the pull request stays red until the code follows.
- `CHANGELOG.md`: Renovate does not touch it. Dependency moves a consumer
  sees (`Cargo.toml` of the published crates, the plugin's `rust-version`)
  are written at release, from the diff since the last tag.
- The version a document names (`DESIGN.md` §9 and `README.md` name the
  plugin's Rust version).
- The renewal of `REPIN_TOKEN` when it expires: it was made on 4 December
  2026 for 90 days, so about 4 March 2027.

## Schedule

Weekly, Monday before 06:00 UTC (owner, 5 December 2026), after a daily
trial. **Why:** the owner merges by hand, so the hour does not matter; the
frequency does: one batch a week, fewer intermediate versions. A checkbox
of the Dependency Dashboard brings an update earlier.

## To watch

- The Dependency Dashboard issue: an update shown as pending forever means
  its datasource gives no release date and the quarantine never lets it
  through.
- A fixup loop: Renovate pushing over the fixup commit again and again
  (seen in serde_markdown with an older workflow).
- A `mise.lock` Renovate wrote in a format newer than the `mise` of the
  workflows reads: merge the `mise` update first.
