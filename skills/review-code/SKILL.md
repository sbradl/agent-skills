---
name: review-code
description: "Guide the user through reviewing changed code: an overview first, then one piece at a time with before, after and why. The user judges each piece, then the agent adds what they missed and fixes what they decide."
disable-model-invocation: true
---

Read [`../../WORKING-AGREEMENT.md`](../../WORKING-AGREEMENT.md) first; it governs this run.

The **review is the user's**. You show the change and explain it, and the user judges it. The user speaks first on every piece; only then name the findings they did not mention. The **decisions are the user's** too: whether something gets fixed, and how. Offer a solution only when the user explicitly asks for one; then give the working agreement's options table.

The measure is a **human reader**: someone who opens this code for the first time and finds no surprises in it.

## Steps

1. **Scope.** Take it from the invocation or from the skill that sent you here. With neither, take the uncommitted changes, new files included; with none of those, the commits of the current branch that the main branch lacks. With nothing to review, say so and stop.
2. **Ground.** Read the whole diff with its tests, the code around it, `docs/architecture.md`, and the glossary of every bounded context concerned. Read what tells the reason for the change: the conversation, the commit messages, the issue. Run the test suite.
   Done when the suite is green. When it is red, show the output and stop.
3. **Pieces.** Cut the diff into pieces. A piece is one idea that fits on a screen, even when it spans several files. Tests go with the code they prove. The same mechanical edit in many places, such as a rename, is one piece, as are generated files. Order the pieces so that each builds on the ones before.
   Done when every changed line belongs to exactly one piece.
4. **Findings.** Review the changes against "What good code looks like" and "What good tests look like", and look for mistakes and risks to data. Report only what these changes brought in or made worse, and drop every finding that fails "What is worth reporting". Keep the rest to yourself for now, each with its piece.
5. **Overview.** Tell the user the scope, what the change does as a whole and why, which parts of the project it touches, and the numbered list of pieces, a line each. Do not mention the findings or their number. Then wait.
   When `docs/architecture.md` is missing, say that the architecture is not reviewed, and that the user can run `architecture` and review again if they want it.
6. **Walk.** Show one piece per message, in the shape below, then wait for the user:
   - A question: answer it and stay on this piece.
   - An opinion, or "continue": name your findings on this piece that the user did not mention, one per message. Name the place, what a reader stumbles over there or what goes wrong, and what it costs to leave it. Then ask what should happen with it. With no findings, add nothing.
   - Something to fix, from the user or from a finding: the user decides whether it is **small** or **big**. Ask when they did not say. Then follow "Fixing".
   - Nothing left to settle on this piece: show the next one.
   - The user can also skip ahead, go back, or end the walk early.

   After the last piece, take the findings that belong to no single piece in the same way.
   Done when every piece has been shown and every finding has a decision, or when the user ends it.
7. **Commit the fixes** apart from the reviewed change: follow [`../commit/SKILL.md`](../commit/SKILL.md). Skip this step without fixes, or when `build` sent you here: its last commit covers them.
8. **Report** what was fixed, what stays by the user's decision, and any pieces not shown together with their findings.

## Fixing

Before the first fix, when the reviewed change is not committed yet, offer to commit it, so that the fixes can get a commit of their own. On a yes, follow [`../commit/SKILL.md`](../commit/SKILL.md).

Fix exactly what the user decided, and run the tests after each fix. A fix leaves the behaviour as it is. Where a decision does change behaviour, write a test for it first and see it fail.

- **Small**: fix it right away, then show the same piece again with its new before and after, and wait again.
- **Big**: stop the walk and fix it. Then restart from step 2, on the whole change with its fixes. The new overview says what the fix changed. Walk only the pieces that changed since the user saw them, and those they have not seen yet. Decisions already made still stand.

## The shape of a piece

- **Heading**: its number out of the total, and its name, such as "3 of 8: Reject expired tokens".
- **Place**: each file with its line number.
- **Before** and **After**: two code blocks, copied from the real code, with enough lines around the change to understand it. For new code, write "new" instead of Before; for deleted code, "removed" instead of After. Shorten long or repeated code, and say what you left out.
  Before is always the code as it was before the reviewed change, and After the code as it is now, fixes included.
- **What**: what the change does, in a few sentences.
- **Why**: the reason, and where it comes from. When no source gives a reason, say that it is your guess.

## What good code looks like

- **No surprises.** A method does what its name says and nothing more. It has no hidden side effects.
- **Small methods.** A method fits comfortably on a small screen.
- **One level of abstraction** per method. A reader can stop at any level and trust the names below it. A split has gone too far when the reader must jump into the parts to understand the level they are on. Then bring the parts together first, and split again along better lines.
- **One place per rule.** No rule is written down twice.
- **Fits the architecture** described in `docs/architecture.md`: things are where they belong, dependencies are allowed ones, and nothing goes against the reasoning behind a decision. Exceptions listed there are fine.
- **Speaks the language.** Names use the glossary's terms.
- **Hardly any comments.** A comment explains why, where the code cannot. A comment that says what the code does goes; so does one that contradicts it.
- **Easy to follow.** Guard clauses replace nested conditions. Named variables and constants explain expressions. Parameters are explicit. Blank lines separate the parts of a method.
- **In a helpful order.** The code comes in the order a reader needs it. Things that change together sit together.
- **Same things look the same.** A reader takes a difference in form for a difference in meaning.
- **No dead code.**
- **Loose coupling.** A change in one place does not force changes in others.

Several of these come from *Tidy First?* (Kent Beck).

## What good tests look like

The rules for production code hold for tests too. In addition:

- **One behaviour per test.**
- **Arrange, Act, Assert**, visible as three parts. An Arrange that several tests share may move out, for example into the constructor of the test class.

## What is worth reporting

A few findings that matter beat a complete list. Report a finding only when you can say what goes wrong because of it, how it would mislead a reader, or how it makes the next change harder. Leave out matters of taste and anything a formatter or linter handles. Report the same problem in several places as one finding.
