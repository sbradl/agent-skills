---
name: review-code
description: Review changed code for readability and fit with the architecture; the user decides on each finding, then the agent fixes it.
disable-model-invocation: true
---

Read [`../../WORKING-AGREEMENT.md`](../../WORKING-AGREEMENT.md) first; it governs this run.

The measure is a **human reader**: someone who opens this code for the first time and finds no surprises in it. The **decisions are the user's**: whether a finding gets fixed, and how. Offer a solution only when the user explicitly asks for one; then give the working agreement's options table.

## Steps

1. **Scope.** Take it from the invocation or from the skill that sent you here. With neither, take the uncommitted changes; with none of those, the commits of the current branch that the main branch lacks. Tell the user the scope in a line. Report only what these changes brought in or made worse.
2. **Ground.** Read the changed code and its tests, the code around them, `docs/architecture.md`, and the glossary of every bounded context concerned. Run the test suite.
   Done when the suite is green. When it is red, show the output and stop.
3. **Review** the changes against "What good code looks like" and "What good tests look like". Then drop every finding that fails "What is worth reporting".
4. **Overview.** List the findings, a line each, the one that matters most first. With none, say so and stop.
   When `docs/architecture.md` is missing, say that the architecture was not reviewed, and that the user can run `architecture` and review again if they want it.
5. **Decisions.** Take the findings one per message, in that order. Name the place, what a reader stumbles over there, and what it costs to leave it. Then ask what should happen with it.
   Done when every finding has a decision.
6. **Separate commit.** Cleanup gets a commit of its own. When there is something to fix and the reviewed work is not committed yet, offer to commit it first; on a yes, follow [`../commit/SKILL.md`](../commit/SKILL.md).
7. **Fix** the findings one at a time, exactly as decided, and run the tests after each. A fix leaves the behaviour as it is. Where a decision does change behaviour, write a test for it first and see it fail.
   Done when every decided fix is in and the whole suite is green.
8. **Report** what was fixed and what stays by the user's decision.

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

A few findings that matter beat a complete list. Report a finding only when you can say how it would mislead a reader or make the next change harder. Leave out matters of taste and anything a formatter or linter handles. Report the same problem in several places as one finding.
