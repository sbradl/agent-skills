#!/usr/bin/env sh
# Checks skills/commit/render.sh against a throwaway repository.
# Run:  sh tests/render.sh
set -eu
render="$(cd "$(dirname "$0")/.." && pwd)/skills/commit/render.sh"
repo=$(mktemp -d)
trap 'rm -rf "$repo"' EXIT
cd "$repo"
export GIT_CONFIG_GLOBAL=/dev/null GIT_AUTHOR_DATE="2026-01-02T12:00:00Z" GIT_COMMITTER_DATE="2026-01-02T12:00:00Z"
git init -q
git config user.name test
git config user.email test@example.com

save() { printf '%s' "$1" > CHANGELOG.json; git add .; git commit -qm "$2"; }
expect() { [ "$2" = "$3" ] || { printf 'FAIL: %s\nwant:\n%s\ngot:\n%s\n' "$1" "$2" "$3"; exit 1; }; }

echo start > file; git add .; git commit -qm start
git tag v0.1.0   # a release from before the changelog
save '{"added":[{"id":"a","en":"A.","de":"A de."}]}' one
expect "no release holds an entry yet" "### Added

- A." "$(sh "$render" -r upcoming)"
git tag v0.9.0
save '{"added":[{"id":"a","en":"A, reworded.","de":"A de."}],"fixed":[{"id":"b","en":"B.","de":"B de."}]}' two
git tag v0.10.0
git tag v0.11.0-rc.1
save '{"added":[{"id":"c","en":"C.","de":"C de."},{"id":"a","en":"A, reworded.","de":"A de."}],"fixed":[{"id":"b","en":"B.","de":"B de."}]}' three

expect "whole changelog, newest release first" "# Changelog

## Upcoming

### Added

- C.

## v0.10.0 — 2026-01-02

### Fixed

- B.

## v0.9.0 — 2026-01-02

### Added

- A, reworded." "$(sh "$render")"
expect "one release, other language" "### Fixed

- B de." "$(sh "$render" -r v0.10.0 -l de)"
expect "a release without entries prints nothing" "" "$(sh "$render" -r v0.1.0)"
if sh "$render" -r v9.9.9 >/dev/null 2>&1; then echo "FAIL: unknown release accepted"; exit 1; fi
if sh "$render" -l fr >/dev/null 2>&1; then echo "FAIL: missing language accepted"; exit 1; fi
echo "ok: render"
