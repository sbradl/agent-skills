# agent-skills

Skills for Claude Code that keep the decisions with you. You decide what gets built, in which order, how it is designed and when it is done. The agent points out risks and does the building.

**These skills are not meant for letting agents run unsupervised for hours.** They stop often, to ask you, to show you something or to wait for your decision. Expect to be there while the agent works. If you want to hand over a task and come back to a finished result, this is the wrong set of skills.

## Why

Coding agents are eager. Give one a vague request and it will invent the missing requirements, choose a design and carry on with whatever it thinks comes next. What comes out looks finished, but much of it was never decided by anyone.

With these skills the agent asks instead of assuming. It asks one question at a time and keeps its own answer to itself. Advice comes only on request, as options with their pros and cons; the few exceptions are named in the skills. Choosing is your job.

The agent still has plenty to do. It reads everything, researches with sources, notices when a document contradicts an issue, sketches UI variants for you to choose from, and writes code test-first without cutting corners.

Two habits run through all the skills. The project has one vocabulary, kept in a glossary per bounded context, and the agent uses it everywhere, in code too. And work moves in small steps, so you see each one before the next starts.

The rules are written down in the [working agreement](WORKING-AGREEMENT.md). Every skill reads it before doing anything else.

### Why not let it run for hours?

- **Wrong turns stay cheap.** An agent that guesses wrong early builds everything else on that guess. When you are there, you correct it after one step instead of after a hundred.
- **You can really review it.** Hours of agent work arrive as one huge change, and huge changes get skimmed. Small pieces get read.
- **You still know your code.** You have to maintain it, explain it and decide what comes next. That is hard with code you first see when it is finished.
- **Your coding skills stay active.** Skills you do not use fade. Here you design, choose the tests, judge the code and, every few cycles in `build`, write some of it yourself.

The price is your time and attention. Long unsupervised runs can work well where the task is clear and a machine can check the result, such as a large mechanical migration. These skills are for the other kind of work, where the decisions are the hard part.

## The skills

- **`setup`**: Notes how the project works: issue tracker, commits, branching.
  - When: At the start of a project, and again when the way of working changes.
  - Why: Most skills need to know the tracker and the commit rules. Written down once, the agent neither guesses nor asks again in every session. No tracker yet? Issues can also live as Markdown files in the repo.
  - Writes: `docs/setup.md`, the branching rules in `CLAUDE.md` or `AGENTS.md`, the tracker when a new one is set up
- **`vision`**: Captures the product vision, or revises it.
  - When: At the start, and again when the direction changes.
  - Why: Without a written vision nothing says what belongs in the product and what does not. It stays short and holds only the big picture. You talk first, and the agent only asks; feature details that come up along the way become issues instead of bloating the vision.
  - Writes: `docs/vision.md`, `docs/research/`, the tracker
- **`ddd`**: Leads a group session to find the shared language.
  - When: With the whole group in one room, to talk through how a part of the business works.
  - Why: Two words for one thing, or one word for two things, end up as misunderstandings and confusing code. A session settles the terms with the people who know the business, and the agent then uses them everywhere. It also helps to carry the concepts over into code: for each central one the session notes which building block it could become, such as an entity, a value object or an aggregate, and `build` picks these ideas up. During the session the agent is the scribe: it records in the group's own words and speaks up only when the group contradicts itself. At the end it checks the results against every document and issue in the project.
  - Writes: `docs/contexts/`, other documents that contradict the results, the tracker
- **`issues`**: Works on the issues in the tracker. It has three operations:
  - Create: turns notes into issues, one per feature or topic. For getting ideas out of notes and documents and into the tracker.
  - Refine: an interview until every acceptance criterion can be checked. For an issue that is not yet clear enough to build.
  - Split: comes in two kinds. Splitting into feature issues shrinks a feature that is too big: parts move out into issues of their own. Splitting into subtasks keeps the feature as it is and breaks it into pieces that can be built one after the other.
  - When: Before building: when there are new notes, when acceptance criteria are unclear, when an issue is too big.
  - Why: An issue is the one place where a requirement lives, with acceptance criteria that tell done from not done. An agent left with unclear criteria fills the gap by inventing, so such an issue stays blocked until it is refined. Each requirement lives in one place only: where a document repeats an issue, the text is replaced by a link to the issue.
  - Writes: the tracker, documents that repeat an issue
- **`backlog-review`**: Compares the top of the backlog with the vision. Changes nothing.
  - When: Now and then, to see whether the backlog still fits the vision.
  - Why: Backlogs drift: off-topic features and upkeep crowd out what the vision asks for. The review shows the drift and leaves the decision to you.
  - Writes: nothing
- **`architecture`**: Writes down the architecture: a diagram of the parts and why they exist, where their code lives, what may depend on what, and the decisions with their reasons.
  - When: Once in an existing project, or before building a new one. Again when the architecture changes.
  - Why: Code shows what was built, but rarely why. With the reasons written down, a newcomer finds their way, and `review-code` can tell when new code breaks the architecture. In an existing project the agent reads the code, asks you for the reasons and lists the places that break the structure; you decide on each. A new project gets a session with the whole team instead, run like a system design interview. In both cases the agent does the maths on the expected load and says where the architecture is too much or too little for it.
  - Writes: `docs/architecture.md`, the tracker
- **`design`**: Helps to find the design for an issue. You bring a rough idea, the agent asks questions to find holes and possible improvements, and the session ends with a review. The result is a rough sketch; the details emerge while building. The agent suggests a solution only when asked.
  - When: `build` runs it as its design session. It can also be called on its own, ahead of building.
  - Why: `build` asks for a design, and a rough idea usually has gaps. Questions find them without taking the design out of your hands. The review checks against SOLID and your written architecture and looks for places where a design pattern helps, but it favours simple code, above all while the project is young.
  - Writes: the tracker (the design as a note on the issue)
- **`build`**: Builds an issue test-first. Starts with a design session that you lead, run by `design`. The agent writes most of the code, but every few red-green cycles you write a test or an implementation yourself. How often is set in `setup` or when calling `build`.
  - When: An issue is ready to be built.
  - Why: The sketch and the choice of what to test are yours, so nothing is built on a design nobody decided. It follows [Canon TDD](https://newsletter.kentbeck.com/p/canon-tdd) by Kent Beck: a list of tests that grows as new cases turn up, then one test at a time, which keeps the agent from writing more than was asked for. Each test must first fail on its own check, and a fresh agent checks that it really proves what its name says. Another one then writes the simplest code that makes it pass, and another one cleans up. That is where the inside of the code gets its design. All of them read the [rules for good code](skills/review-code/GOOD-CODE.md) before they write, the same ones `review-code` checks against.
  - Writes: code, the tracker, git after every cycle, `CHANGELOG.json` at the end
- **`review-code`**: Guides you through reviewing changed code. First an overview, then one piece at a time, with before and after, what was done and why. After each piece you give your opinion or say "continue"; then the agent names what you missed.
  - When: `build` ends with it. It can also be called on its own, for any change.
  - Why: Code is read far more often than it is written. A raw diff comes in file order and does not say why, so here the pieces come in an order that makes sense, small enough to judge one by one. You speak first, which keeps the judgement yours. The agent checks for no surprises, small methods, one level of abstraction and a fit with the architecture, and reports only what matters. You decide what gets fixed. A small fix is made right away and the piece shown again; after a big one the review restarts with the pieces that changed.
  - Writes: code, git and `CHANGELOG.json` when something gets fixed or you let it commit
- **`commit`**: Conventional commits, one per logical change, plus a changelog for end users. Also shows the changelog as Markdown and makes releases, with `/commit release`.
  - When: The work is done. You review and push.
  - Why: One commit per logical change keeps the history readable and easy to review. The changelog is written while the change is fresh, in words an end user understands, and in every language the project ships in. The version of each entry comes from the git tags, so a release needs no extra bookkeeping.
  - Writes: git, `CHANGELOG.json`, code when a check fails while committing, a tag and the remote when you release
- **`retro`**: Looks back on how you or your team and the agent work together. Keeps what works and ends with a few actions.
  - When: Now and then, for example after a finished feature, or when working together feels rough.
  - Why: Actions from a retro are easily forgotten. Here each one has a reason and a goal you can observe, and lives in the tracker. The next retro starts by checking whether it worked. The agent brings findings too, also from earlier agent sessions if you allow it, but you judge what was good or bad. It works like a retro board, shown as a page in the browser that updates as you go: with `/retro collect` each member puts up cards, their own and some from their agent sessions, and nothing is shared before they approve it. With `/retro hold` the team discusses every card and decides on the actions. It is the only skill that changes the working agreement, which applies to all your projects.
  - Writes: `docs/retros/`, the tracker, the working agreement
- **`research`**: Looks into a question and writes a note with sources.
  - When: Any time a question needs sources.
  - Why: An agent answering from memory may be wrong or out of date. A note built on first-hand sources can be checked and used again. Besides the findings, each note recommends up to three short reads, about 15 minutes each, so you can get into the topic yourself.
  - Writes: `docs/research/`
- **`help-me`**: For when it is unclear what to do next. Asks a few questions, then lists options with pros and cons.
  - When: Any time, also in the middle of another skill.
  - Why: Sometimes you are stuck. The questions come first, so the thinking stays with you and the options fit your answers.
  - Writes: nothing

The list follows the usual order of work. A skill is called by name, followed by what it should work on, for example `/issues refine #12`.

The paths are inside the project where the skill runs. A skill that creates or changes issues also replaces text in documents that repeats an issue; you approve each change.

## Using them

Link the skills into the project:

```sh
mkdir -p .claude/skills .claude/rules
ln -s /path/to/agent-skills/WORKING-AGREEMENT.md .claude/
ln -s /path/to/agent-skills/skills/* .claude/skills/
ln -s /path/to/agent-skills/skills/review-code/GOOD-CODE.md .claude/rules/
```

The last link makes the [rules for good code](skills/review-code/GOOD-CODE.md) apply to all code the agent writes, also when no skill is running. Claude Code loads them at the start of every session. It asks once per project whether it may load files from outside the project; the rules only load after a yes. To have them in all your projects without that question, link the file into `~/.claude/rules/` instead.

The working agreement has to be linked as well, because the skills look for it two folders up.

After that, start with `/setup`. Apart from `research`, no skill starts on its own. They run when called.

The repo also has a plugin manifest, so `claude --plugin-dir /path/to/agent-skills` should work too. The skills are then called `/agent-skills:setup` and so on. That route is little tested, and the rules for good code still need their link.

## License

[MIT](LICENSE)
