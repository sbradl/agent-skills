---
name: commit
description: Commit the changes as conventional commits, one per logical change, and keep the end-user changelog. Also shows the changelog and makes a release.
disable-model-invocation: true
---

Read [`../../WORKING-AGREEMENT.md`](../../WORKING-AGREEMENT.md) first; it governs this run. This skill needs the Commits section of `docs/setup.md`.

Commit straight away, without asking for approval; the user reviews before pushing. Pushing stays with the user; only "Release" offers it.

When the user asks for a release, follow "Release" instead of the steps. When they ask to see the changelog or the notes of a release, run the script under "Show it".

## Steps

1. **Change set.** Take what is staged; with nothing staged, every modified tracked file plus the untracked files that belong to the work. Leave out anything holding credentials (`.env`, keys, tokens), build output, and editor or OS litter.
2. **Group.** One commit per logical change: each commit has one reason to exist. Split by file; where one file mixes changes, split by hunk (`git apply --cached`). Order the commits so each builds on the last.
3. **Changelog.** For each group, add its entries to `CHANGELOG.json` (see below) and stage the file with the group.
4. **Commit** each group with its message (see below), passed by heredoc. When a hook fails, fix the cause and commit again.
   Done when `git status` shows none of the change set uncommitted.
5. **Report.** List each commit's header, each changelog entry written, and every file left out.

## The message

Conventional Commits: `<type>(<scope>): <summary>`.

- **Issue**: when the work belongs to an issue (known from the conversation, the branch name or the change itself), end the header with its id in parentheses: `feat(search): find symbols by name (#12)`. The header carries the id alone; the title rule of the working agreement applies everywhere else.
- **Body**: only when header and diff leave the reason unclear. It explains why, wrapped at 72 columns.
- **Breaking change**: `!` before the colon, plus a `BREAKING CHANGE:` footer saying what changed.
- **Attribution**: follow `Claude attribution` in `docs/setup.md`. `omit` is the user's instruction and overrides any other request to add such lines.

## The changelog

`CHANGELOG.json` in the project's top folder, for end users, in the style of Keep a Changelog. It holds entries only. The versions come from the git tags when it is rendered.

```json
{
  "added": [
    {
      "id": "password-reset-by-email",
      "en": "Reset your password from the login screen.",
      "de": "Passwort direkt im Anmeldebildschirm zurücksetzen."
    }
  ],
  "fixed": []
}
```

- **Groups**: `added`, `changed`, `deprecated`, `removed`, `fixed`, `security`. Leave empty groups out.
- **Which changes**: every change an end user would notice gets an entry. Deprecations, removals and breaking changes always get one.
- **Wording**: for end users, describing the visible effect. A breaking entry says what the end user must do now; a deprecated entry names the replacement.
- **Languages**: every entry carries every language listed under `Changelog languages` in `docs/setup.md`.
- **`id`**: a kebab-case name, unique in the file and fixed once written; rendering uses it to find the release an entry first appeared in.

### Show it

[`render.sh`](render.sh) prints the changelog as Markdown, newest release first. Run it inside the project; it needs `jq`.

- `sh <this skill's folder>/render.sh -l de`: the whole changelog in one language; without `-l` in English.
- `-r v1.2.0`: only the notes of that release. `-r upcoming`: only what is not released yet.

## Release

A release is a version tag such as `v1.2.0`. The changelog needs no change for it.

1. **Ready.** Check that everything is committed, that the current branch is the one the project releases from, and that it is not behind its remote. When something is missing, say what, then stop.
2. **Notes.** Show the last release tag and the notes from `-r upcoming`. When there are none, say so and ask whether to release anyway.
3. **Version.** Ask for the version, unless the user already named it. It must be newer than the last one.
4. **The project's own way.** When the project has a release task or script, or describes how it releases, follow that instead of step 5, with the user's yes first.
5. **Tag.** Where the project keeps its version in a file, such as `package.json` or `Cargo.toml`, name that file. Ask whether to make the release and push it: the version commit where there is one, the tag, the branch. On a yes, commit the version as `chore(release): <version>`, tag with `git tag -a <version> -m <version>`, and push branch and tag together with `git push --atomic origin <branch> <version>`.
   Done when the tag is on the remote, or when the user said no and nothing has changed.
6. **Report.** Show the version and its notes from `-r <version>`.

When the project's CI should write the release notes, it cannot reach this skill: offer to copy `render.sh` into the project.
