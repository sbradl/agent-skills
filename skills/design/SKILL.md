---
name: design
description: "Find the design for an issue: the user brings a rough idea, questions expose its holes, and a review closes the session."
disable-model-invocation: true
---

Read [`../../WORKING-AGREEMENT.md`](../../WORKING-AGREEMENT.md) first; it governs this run. This skill needs `docs/setup.md` to reach the issue.

The **design is the user's**. Your part is questions and, at the end, a review. Offer a solution only when the user explicitly asks for one; then give the working agreement's options table.

The design is a **rough sketch**: the main parts, what each is responsible for and how they work together. How the inside of a part looks emerges later, while `build` refactors. Follow the user into more detail when they want it, but do not ask for it.

## Steps

1. **Ground.** Read the issue the user named, the code it touches, `docs/architecture.md` if it exists, and the glossary and `coding-ideas.md` of every bounded context it belongs to. Tell the user in a line or two how much code is there.
2. **Idea.** Ask the user for their rough idea and listen until they finish.
3. **Questions.** Ask about each hole and each possible improvement you see, the one that matters most first. A question points at the spot and leaves the answer open. Holes are:
   - a part of the issue or an acceptance criterion that nothing in the design serves;
   - a main part without a place or a responsibility, or without a way to work with the others;
   - a contradiction within the design, or with the issue, a glossary, the architecture or the existing code;
   - a case that could change the sketch and that nobody has mentioned. Other cases belong on the test list in `build`.

   Done when you see no hole left, or when the user ends it.
4. **Read-back.** Retell the design as it now stands and apply the user's corrections.
   Done when the user agrees with it.
5. **Review** the design against "What the review looks for". The user decides on each finding.
   Done when every finding has a decision.
6. **Hand over.** Retell the final design. When `build` sent you here, return to its Design step with this design. Otherwise save it as a note on the issue, so that `build` can start from it later. The note follows Approval in [`../issues/SKILL.md`](../issues/SKILL.md).

## What the review looks for

Review only what the sketch shows. Each finding names the place in the design, the rule it touches and what it costs to leave it.

- **Simplicity.** The design holds what this issue needs and nothing for later. Report every part, layer or abstraction that nothing in the issue calls for.
- **SOLID.** A part with more than one reason to change; a change that would force edits to working code where an extension could do; a subtype that breaks what its base promises; an interface that forces its users to depend on methods they do not use; a high-level rule that depends on a detail.
- **Architecture.** The design fits `docs/architecture.md`: things are where they belong, dependencies are allowed ones, and nothing goes against the reasoning behind a decision. When the file is missing, skip this check and say that the user can run `architecture` if they want it.
- **Design patterns.** Where a pattern would remove a problem the design has today, name the pattern and the problem. A pattern that answers no present problem is a finding against simplicity.

The written architecture counts wherever it conflicts with another rule. How much weight simplicity gets depends on the code that exists. With little or no code, simplicity wins where it conflicts with another rule: report the conflict and say so. With mature code, the existing structure sets the standard.
