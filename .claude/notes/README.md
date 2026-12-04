# Project notes

Project state, deferred work, measurements, and references that must
outlive one machine (see `.claude/rules/project-notes.md`). Read this index
before planning; open a note when its topic comes up.

| Note | What it holds |
| - | - |
| [crates-io-publish.md](crates-io-publish.md) | crates.io: both crates published (0.4.3 the latest); Trusted Publishing and the social preview still to do |
| [dependency-updates.md](dependency-updates.md) | Renovate: what it tracks, the fixup workflow and its token, what stays manual, what to watch |

## References

- Design and decisions: `DESIGN.md` at the repository root.
- Anchor consumer: Knowqore, `github.com/sonalect/knowqore`, usually
  cloned as `../knowqore` (`.claude/rules/consumers.md`).
- Plugin catalog for Bazel: `github.com/sonalect/bazel_utils`,
  `protoc/plugins/` (one `registry.bzl` per plugin). Plugins v0.4.2 and
  v0.4.3 are not in it yet; adding them is in the `versioning` skill.
