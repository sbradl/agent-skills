---
name: setup
description: Record how this project works (issue tracker, commits, branching) in docs/setup.md for the other skills.
disable-model-invocation: true
---

Read [`../../WORKING-AGREEMENT.md`](../../WORKING-AGREEMENT.md) first; it governs this run.

## The config

`docs/setup.md` is the single place other skills look up how this project works. One section per topic:

```markdown
# Project setup

## Issue tracker
- Tracker: <which one>
- Location: <URL or project key>
- Access: <the tool or command that reads and writes issues>
- Order: <where the ordering of issues lives>

## Commits
- Changelog languages: <language codes, the primary one first>
- Claude attribution: <keep or omit>

## Build
- User's turn: <every nth red-green cycle, or never>
```

**Local markdown**: a tracker option for projects that keep issues in the repo. Location: `docs/issues/`, one file per issue named `<id>-<slug>.md` with a running number as id. Each file has front matter for status (open or closed), labels and parent issue, then the title as heading, then description and acceptance criteria. Access: reading and editing those files. Order: `docs/issues/BACKLOG.md`, a list of open issues by id and title, top first.

**Order**: trackers with built-in ranking (Jira) carry the order themselves; on GitHub it lives in a GitHub Project, so ask which one, and help create it when there is none.

**Commits**: ask in which languages the end-user changelog is written, and whether commits carry the "Co-Authored-By: Claude" line.

**Build**: ask how often the user writes a test or an implementation themselves during `build`: every nth red-green cycle, or never.

**Branching**: ask which branching strategy the project follows. Every agent session must see it, so it goes into the project's agent instructions instead of the config: a short "Branching" section in the `CLAUDE.md` or `AGENTS.md` that already exists, or a new `AGENTS.md` when neither does. Show it with the config in the Save step.

Credentials stay with the user's tools; the config names the tool, never a secret.

## Steps

1. **Existing config.** If `docs/setup.md` exists, read it; this run changes only what is missing or what the user wants changed.
2. **Detect.** Gather what the project and its tools already reveal: git remotes, `gh`, tracker links and issue templates in the repo, connected tracker tools.
3. **Confirm and ask.** Show what you found for confirmation, then ask for whatever is still unknown.
4. **No tracker yet.** Ask which tracker the user wants and help set it up. Confirm with the user before creating anything outside the project folder.
5. **Verify.** Read the issue list through the recorded access.
   Done when that read succeeds.
6. **Save.** Show the config and save it to `docs/setup.md` once the user approves.
7. **What next.** Only on a first run, when step 1 found no config: close with a few lines on where to go from here, each skill with its purpose.
   - `/vision` captures the product vision. It makes clear what belongs in the product and what does not.
   - `/ddd` brings the whole group together to agree on a shared language, which the issues and the code then use.
   - `/architecture` writes down the parts of the system and the reasons behind them. In a new project it leads the team through a system design session.
   - `/issues` turns your notes into issues that are clear enough to build.
   - `/help-me` is there whenever you are unsure what to do next, also in the middle of another skill. It asks a few questions, then lays out your options.
