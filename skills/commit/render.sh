#!/usr/bin/env sh
# Print CHANGELOG.json as Markdown. An entry belongs to the oldest release tag
# whose CHANGELOG.json holds its id; entries in no tag are "Upcoming".
# Usage:  sh render.sh [-l lang] [-r tag|upcoming]
#   -l  language of the entries             (default: en)
#   -r  print only the notes of one release, or of what is not released yet
# Run it inside the project. Needs jq, and all tags: in CI, fetch the full history.
# shortcut: knows only tags like v1.2.3 or 1.2.3, extend the grep for other schemes.
set -eu

lang=en
only=""
while getopts l:r: opt; do
  case $opt in
    l) lang=$OPTARG ;;
    r) only=$OPTARG ;;
    *) exit 2 ;;
  esac
done

command -v jq >/dev/null || { echo "error: jq is required" >&2; exit 1; }
cd "$(git rev-parse --show-toplevel)"
[ -f CHANGELOG.json ] || { echo "error: no CHANGELOG.json in $PWD" >&2; exit 1; }

# One {version, date, ids} per release tag, oldest first.
releases=$(
  git tag --merged HEAD --sort=v:refname | { grep -E '^v?[0-9]+\.[0-9]+\.[0-9]+$' || true; } |
    while IFS= read -r tag; do
      if git cat-file -e "refs/tags/$tag:CHANGELOG.json" 2>/dev/null; then
        content=$(git show "refs/tags/$tag:CHANGELOG.json")
      else
        content='{}'
      fi
      printf '%s\n' "$content" | jq -c --arg version "$tag" \
        --arg date "$(git log -1 --format=%as "refs/tags/$tag")" \
        '{version: $version, date: $date, ids: [.. | objects | .id? // empty]}'
    done | jq -s .
)

jq -r --argjson releases "$releases" --arg lang "$lang" --arg only "$only" '
  def groups: ["added", "changed", "deprecated", "removed", "fixed", "security"];
  def title: (.[0:1] | ascii_upcase) + .[1:];
  def text: .[$lang] // error("\(.id) has no \($lang) text");
  def release_of($id): first($releases[] | select(.ids | index($id)) | .version) // "upcoming";

  . as $log
  | [groups[] as $group | ($log[$group] // [])[]
      | {group: $group, release: release_of(.id), text: text}] as $entries
  | def notes($release):
      [groups[] as $group
        | [$entries[] | select(.release == $release and .group == $group) | "- " + .text]
        | select(length > 0) | "### \($group | title)\n\n" + join("\n")]
      | join("\n\n");
    if $only != "" then
      if $only == "upcoming" or any($releases[]; .version == $only) then notes($only)
      else error("no release tag \($only)") end
    else
      [{version: "upcoming", heading: "Upcoming"}]
        + ($releases | reverse | map({version, heading: "\(.version) — \(.date)"}))
      | map(notes(.version) as $notes | select($notes != "") | "## \(.heading)\n\n\($notes)")
      | ["# Changelog"] + . | join("\n\n")
    end
' CHANGELOG.json
