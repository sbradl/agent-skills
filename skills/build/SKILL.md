---
name: build
description: Build an issue test-driven, starting with a rough design sketch that the user leads.
disable-model-invocation: true
---

Read [`../../WORKING-AGREEMENT.md`](../../WORKING-AGREEMENT.md) first; it governs this run. This skill needs `docs/setup.md` to reach the issue and to commit.

Every build starts with a design session, however small the issue, unless the issue already carries a design. In every case, all production code is written test-driven, as Kent Beck describes it in "Canon TDD": a list of tests, then one test at a time through red, green and refactor. A review of each test before its code is our addition. The **design is the user's**, and so is the decision **what to test**: they propose, you build.

## Your part in the design

The design session follows [`../design/SKILL.md`](../design/SKILL.md): questions during the session, a review at its end.

- **A rough sketch is enough.** The session settles the main parts, what each is responsible for and how they work together. How the inside of a part looks emerges later, while refactoring.
  - *Little or no code*: the sketch comes from the user's words.
  - *Mature code*: the code leads by example. The sketch needs only what the existing examples leave open.

  The sketch is enough when you can say where the first test belongs and which part it calls. Ask only for what is missing for that.

## Steps

1. **Issue.** Read the issue the user named, with its notes. When it is labelled `needs refinement`, tell the user to refine it with `issues`, then stop.
2. **Code.** Read the code the issue touches, and `docs/architecture.md` if it exists. Tell the user in a line or two how much is there and which existing examples you would follow.
3. **Glossary and coding ideas.** Both live with the bounded context, in `docs/contexts/<context name>/`: `glossary.md` and `coding-ideas.md`. Read them for every context this issue belongs to. Restate the coding ideas, each with its justification. With none, say so.
4. **Prototype**, only when the issue brings new UI. Ask the user for the variants they want to see, and suggest three of your own, a line each. This is an exception to "Advice only on request". Build the variants the user confirms as a throwaway prototype and show them side by side. The user picks the prototype's form: throwaway code in the app itself, or a small web page that looks like the existing app.
   As soon as the user has picked a variant, add a note to the issue: that a prototype decided this, and exactly what was decided, in enough detail to build the variant without the prototype. The note follows Approval in [`../issues/SKILL.md`](../issues/SKILL.md). Then delete all prototype code, in either form.
   Done when the note is on the issue and the prototype is gone; the design starts from the picked variant.
5. **Design.** Run the design session: follow [`../design/SKILL.md`](../design/SKILL.md) from its Idea step, since steps 1 to 3 here cover its Ground step.
   When the issue carries a design from an earlier session, retell that instead, say where the code has changed since, and apply the user's corrections. Then run the session only for what is still open.
   Done when the user agrees with the design and it is enough.
6. **Test list.** Ask the user which behaviour to test: the basic case, its variants, what can go wrong, and what must keep working. The list holds behaviour only, a line each, and says nothing about how the code works inside. It covers at least every acceptance criterion of the issue. The user may leave the smaller cases to you; then you add those yourself.
7. **List check.** Report missing cases and duplicates; the user decides on each. The list need not be complete, since it grows while you build.
   Done when every acceptance criterion has a test and every finding has a decision.
8. **TDD loop.** When there are uncommitted changes from before this build, ask the user what should happen with them first, so that they stay out of its commits. Then pick one test from the list, usually the smallest step from what already works, and take it through "The TDD loop". Only then pick the next, and turn no other item into a test before that. Mark each finished test off the list and commit the cycle.
   Done when the list is empty, the whole suite is green and every cycle is committed.
9. **Code review** of everything the issue changed: follow [`../review-code/SKILL.md`](../review-code/SKILL.md). Refactoring has kept the single steps clean; here the user goes through the whole, piece by piece.
10. **Last commit.** Commit what the review changed, together with the changelog entries for the whole issue: follow [`../commit/SKILL.md`](../commit/SKILL.md). Do this also when the review found nothing.
   Done when nothing from this build is left uncommitted.
11. **Reminder.** Remind the user to try the result themselves against the acceptance criteria, and to tell you to close the issue once it is what they wanted. Name the issue and say how to start what was built. Close it only when they say so, following Order in [`../issues/SKILL.md`](../issues/SKILL.md).

Where the sketch turns out not to fit the code, stop and bring it back to the user.

## The TDD loop

Brief each subagent with the sketch, the one test from the list, the files concerned, and the paths of [`../review-code/GOOD-CODE.md`](../review-code/GOOD-CODE.md), of `docs/architecture.md` and of the `glossary.md` of every bounded context the issue belongs to, as far as they exist. Tell it to read those documents first, to write code and tests by the rules of the first, to take its names from the glossary and to keep to the architecture. It reports back the output of its test run and every new case it came across.

- **Red subagent.** Writes the test: setup, call and assertions. This is where it is decided how the new behaviour is called. Works out the expected values from the requirement, never by copying what the code returns. Adds just enough for the test to compile and run to its assert: an empty method where nothing is returned, a degenerate return value such as `null` otherwise. Then runs the test.
  Done when the test fails for the **right reason**: the assert the test itself wrote. A compile error or an exception from unfinished code (`NotImplemented` and the like) is the wrong reason; keep working until the assert is what fails. A test that passes at once comes back to the user.
- **Test review subagent.** A fresh one, before any code is written for the test. It gets the requirement behind the test as well, reads only, and changes nothing. It asks whether the test keeps the promise of its name:
  - **As strong as its name.** The assertion checks exactly what the name says: the full text, the order, that something is absent.
  - **Can fail.** For each assertion it names a mistake in the code that would make it fail. An expected value worked out the way the code would do it fails this check. So does one that an empty or zero result would meet, or a setup in which the difference the name speaks of cannot show.
  - **From outside.** It calls the behaviour the way its users do. It reaches into no internals and needs nothing that the code would offer only for tests.

  Each finding names the place, what the name promises, and what the test really checks. The red subagent fixes the findings and proves the test red again, then a fresh reviewer looks once more. When the second review still has findings, bring them to the user.
  Done when a review has no findings, or when the user has decided on those that are left.
- **Green subagent.** A fresh one. Writes the minimal production code that satisfies the test, choosing the simplest transformation by Uncle Bob's Transformation Priority Premise. The rules for good code hold for the lines it writes, but it leaves the tests as they are and does not refactor: restructuring comes in the next step. Then runs the tests.
  Done when the whole suite is green.
- **Refactor subagent.** A fresh one, on green only. This is where the inside of the code gets its design. Looks at the new code and what it touches, tests included, and improves it by the rules for good code. The behaviour stays the same, and no test loses an assertion or gets weaker. Goes no further than this step needs: duplication is a hint, not a command, and finding nothing to improve is a good result. Runs the tests after each change.
  A change that goes beyond the sketch, such as a new main part or a responsibility that moves, comes back to the user first. So does a change to code the user wrote.
  Done when the whole suite is green.
- **Commit**, once the refactoring is done and the suite is green. Follow [`../commit/SKILL.md`](../commit/SKILL.md) with the files of this cycle only, and leave its Changelog step for the last commit of the build. Each cycle is then a safe point to return to. Subagents never commit.
- **New cases.** Whoever finds a case that is missing adds it to the list, at any time; it waits there for its turn. Tell the user what was added. When the requirement does not say what should happen in that case, ask them. When a new case shows that finished work was on the wrong track, stop and ask the user whether to go on or to start over with the tests in another order.
- **The user's turn.** Every nth cycle the user writes one half themselves, so they stay in the code. Take n from the invocation, otherwise from `User's turn` in `docs/setup.md`; when neither gives it, ask before the loop starts. `never` switches the turns off.
  On such a cycle, name the test that is up and ask the user which half they write: the test or the implementation. A subagent does the other half as usual. Wait until the user says they are done, then run the tests yourself and hold their half to the same Done rule. A test they wrote gets the test review too; its findings go to them. When it misses the rule, show the output and leave the fix to them. Their code stays as they wrote it, unless they agree to a refactoring.
