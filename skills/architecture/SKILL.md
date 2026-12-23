---
name: architecture
description: Write down the architecture in docs/architecture.md, from the existing code or, in a new project, from a system design session with the team.
disable-model-invocation: true
---

Read [`../../WORKING-AGREEMENT.md`](../../WORKING-AGREEMENT.md) first; it governs this run.

The **architecture is the user's**. You read, ask and write down. Offer a solution only when the user explicitly asks for one; then give the working agreement's options table. The user may be a team in one room, with one person typing for everyone.

## The document

`docs/architecture.md`, always in this shape, from the big picture down to the code:

```markdown
# Architecture of <product name>

## Overview
<A Mermaid diagram as drawn in a system design interview: the parts, the outside systems, and what flows between them.>

## Numbers
<The assumptions and the estimates that shaped the design, each with its calculation, and the reference numbers they were held against, each with its source.>

## Parts
<Each part: what it does and why it exists.>

## Where to find it
<Each part with the folders or projects that hold its code.>

## How the code is structured
<The big picture inside the parts: layers or modules, and what belongs where.>

## Dependencies
<Which part may depend on which. Whatever is not listed is not allowed.>

## Decisions
<Each decision with the reasoning behind it, and what was turned down.>

## Exceptions
<Each place in the code that may break the structure, with the reason.>
```

- The reader has never seen the project. After the overview they know which parts exist and why; after the rest they know where new code goes.
- Dependencies, "what belongs where" and decisions are precise enough that a reviewer can tell whether new code breaks them.
- Stay with the big picture: no classes or methods, except as an example.
- The reasons come from the user or from a project document. Code shows what was built, not why. Where nobody knows the reason, write "Reason unknown".
- Leave out a section that has nothing to hold yet.

## Steps

1. **Ground.** Read `docs/architecture.md`, `docs/vision.md`, the glossaries and any other document on the architecture, as far as they exist. Look at how much code there is, and tell the user in a line or two what you found.
2. **Work it out.** With code, follow "From the code". Without code, follow "The system design session".
3. **Approval.** Show the full draft; when the document already exists, show only what changes. Apply the user's edits, and save once the user approves.

## From the code

1. **Read** the project structure, the build files, the entry points and the dependencies between the parts. Go only as deep as the document needs.
2. **Compare**, when the document already exists: this run updates it. Collect each difference between the document and the code.
3. **Read-back.** Show the diagram and the parts as you understood them, and apply the user's corrections.
   Done when the user agrees with the picture.
4. **Reasons.** Ask for the reasoning behind each part and each decision you can see in the code but find explained nowhere, the most far-reaching first.
   Done when each has a reason, or when the user ends it.
5. **Numbers.** Ask for the load the system carries today and the load the user expects, measured figures before estimates. Work out what is missing as in stage 3 of the system design session. Then follow "The fit check". A part the user decides to change becomes an issue: follow [`../issues/SKILL.md`](../issues/SKILL.md) in Create mode.
   Done when every finding has a decision, or when the user has no numbers and wants to skip this step.
6. **Places that differ.** List every place where the code breaks the structure that the rest follows, and every difference from step 2. Then take them one per message; the user decides on each.
   - A place that may stay goes under "Exceptions" with its reason.
   - A place that should be fixed becomes an issue: follow [`../issues/SKILL.md`](../issues/SKILL.md) in Create mode. This skill leaves the code as it is.
   - Where the structure itself has changed, the document follows.

   Done when every place has a decision.

## The system design session

It runs like a system design interview in which the team designs and you ask. Let the team discuss, and record what they agree on. Tell them the stages at the start. Ask about each hole and each contradiction, as a question that leaves the answer open.

1. **What it must do.** The few uses that shape the system. Start from the vision and the issues where they exist, and ask the team to confirm them.
2. **What it must withstand.** How many users and how much data, how fast, how reliable, how secure. Also the limits: budget, team, existing systems, rules to follow.
3. **Back of the envelope.** Estimate the load from the numbers of stage 2: requests per second on average and at peak, storage per year, bandwidth, memory for what must be quick to reach, and rough cost. Take only those that could change the design. The team gives the assumptions; you do the arithmetic in round numbers and show each step. Next to the results, put what typical setups can carry, as described under "Reference numbers". Then ask what this means for the design.
   Done when the team agrees with the assumptions and the results.
4. **Data and interfaces.** The main things the system stores, how they relate and how they are read and written. Then the main calls from outside, each with what goes in and what comes out.
5. **The big picture.** The team names the parts, why each exists, and what flows between them. Draw the diagram and show it again whenever it changes.
6. **Walk through.** Take each use from stage 1 through the diagram, step by step. Ask what happens at each part, and what happens when a part fails.
   Done when every use gets through without a hole.
7. **Go deeper.** The team picks the parts that carry the most risk. For each, ask how it meets what stage 2 demands, and hold it against the estimates: where the first bottleneck is, and what happens at ten times the load. Calculate again where the design has changed the numbers.
8. **Fit check.** Follow "The fit check".
   Done when every finding has a decision.
9. **Structure and dependencies.** What belongs where in the code, and which part may depend on which.
10. **Decisions.** Retell each decision with its reasoning and with what was turned down, and apply the team's corrections.
   Done when the team agrees with the record.

Open points stay with the team; they go into no file. "Where to find it" follows once there is code: tell the team to run `architecture` again then.

## The fit check

Hold the whole architecture against the numbers and say plainly where the two do not fit:

- **Too much**: a part, copy or layer that the numbers do not call for, because a simpler setup carries the load with room to spare. Another reason may still justify it, such as reliability, security or separate teams; ask for it.
- **Too little**: a part that the expected peak would overload, or that misses a demand on speed, reliability or security.

Each finding names the part, the estimate or measured figure, and the reference number it is held against. The user decides on each.

## Reference numbers

Reference numbers tell the team what common hardware and software can carry, so they can judge their own estimates. They are facts for the discussion, not a proposal to use that product.

- Give them for the kinds of parts the team is considering: databases, caches, queues, web servers, storage, networks.
- Name the whole setup: the product, the cores, the memory, the kind of disk, and the workload. For example: "PostgreSQL on a server with <y> cores, <z> GB of RAM and an NVMe disk: about <x> simple write transactions per second".
- Look the number up in published benchmarks or the maker's documentation, and name the source. Where you find none, call it a rule of thumb from memory.
- Give a range rather than a single figure, and say what pushes it down: larger rows, complex queries, contention, waiting for copies.
- A benchmark shows the best case. Where a decision hangs on a number, or the estimate comes close to it, say that the team should measure it with their own workload.
