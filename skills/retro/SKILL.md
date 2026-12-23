---
name: retro
description: Look back on how the user or team and the agent work together, keep what works, and agree on actions with a reason and an observable goal.
disable-model-invocation: true
---

Read [`../../WORKING-AGREEMENT.md`](../../WORKING-AGREEMENT.md) first; it governs this run. This skill needs `docs/setup.md` to reach the tracker.

A retro improves **how the user or team and the agent work together**. It keeps what works and ends with a few actions that get done. The user may be a team in one room, with one person typing for everyone.

Both sides bring cards and ideas for actions; here you may offer yours without being asked. The **judgement is the user's**: whether something was good or bad, and which actions to take. Look at how the work went, never at who is to blame.

## The board

It works like a retro board: before the meeting each member puts up cards, and in the meeting the team discusses every card and decides on actions.

The cards live in `docs/retros/board/`, one file per member. A page in the browser shows them. Open it at the start of either mode and keep it up to date as you go: save every change the moment it is agreed, so everyone sees it on the board. [`BOARD.md`](BOARD.md) says how to show the page and how the files look.

Each card is one item in a sentence or two, under "Went well" or "Did not go well". The side is its author's first view; the team's judgement follows in the meeting.

## Modes

Take the mode from the invocation; when it names none, ask. Someone who works alone can go straight to Hold.

### Collect

Each member runs this for themselves, on the machine that holds their agent sessions, as often as they like between two retros.

1. **Own cards.** Show the board with the member's own cards. Ask what they want to put up, and add each card as they name it.
2. **Cards from sessions.** Once the member agrees, read their agent sessions of this project since the newest retro in `docs/retros/`; with no retro yet, ask since when. Offer what you find in the conversation, as described under "Cards from agent sessions".
   Put up those the member picks, on the side they choose.
3. **Approval.** The whole team will read the cards, so ask the member to look over the board and remove or reword whatever they want.
   Done when the member approves the cards.
4. **Hand in.** Tell the member to commit and push their file, so that it is on the board for the meeting.

### Hold

The user or the whole team, together. Ask the user to pull the latest changes first, so that no pushed card is missing. Then show the board, and record in `meeting.js` what each step brings.

1. **Last actions.** Fetch the open issues labelled `retro`. For each, say what its goal was and what you can see of the result, then ask whether the goal was reached.
   - Reached: close the issue, following Order in [`../issues/SKILL.md`](../issues/SKILL.md).
   - Not reached: the user decides whether to keep, change or drop the action.

   Done when every action has a decision. With none open, go on.
2. **The board.** Read all cards and tell the team whose cards are there. Ask whether anyone wants to add some now: said aloud, from notes and protocols the team wrote, or, for someone who works alone, from the agent sessions on this machine as in Collect. Add what earlier retros in `docs/retros/` show to come up again.
3. **Group.** Put cards about the same thing together, on the board. The team corrects the groups.
4. **Discuss** every card or group, one per message: highlight it on the board, read it out, let its author explain it, and ask what the team makes of it. The team judges whether it was good or bad. It can be both: someone who worked on a Sunday showed commitment, yet the work should never have needed a Sunday. Then record both sides apart. Where the team disagrees, record each view.
   Done when every card has been discussed.
5. **Keep doing.** List what went well and should continue, and apply the user's corrections.
6. **Actions.** Ask which of the problems to work on now. For each, ask what lies behind it, then collect ideas for actions, the user's first and then yours. The user picks. Every action has:
   - **what** will be done, concrete enough to start;
   - **why** it is necessary;
   - **a goal** that can be measured or observed, so the next retro can tell whether the action worked.

   Ask for whatever is missing. When there are more than three actions, say that few actions get done more often than many; the user decides.
   Done when every picked action has all three.
7. **Record.**
   - Each action becomes an issue labelled `retro`: follow [`../issues/SKILL.md`](../issues/SKILL.md) in Create mode. The reason goes into the description, the goal into the acceptance criteria. The issue stays open until a retro finds the goal reached.
   - An action that changes a rule for the agent also changes the working agreement; see below.
   - The retro itself goes to `docs/retros/<date>.md` once the user approves it: what went well, what did not, and the actions by issue id and title. Then clear the board: delete the discussed cards, `meeting.js` and the view folder.

## Cards from agent sessions

- Offer the few that matter most, good and bad.
- Look for corrections the user had to repeat, rules that were broken or got in the way, work that was thrown away, and things that went smoothly.
- Describe what happened and where you saw it, without calling it good or bad.
- Leave out secrets and private matters.

## Changing the working agreement

There is one working agreement for all projects. Tell the user so before the first change.

- Show the old and the new wording, and change the file only once the user approves.
- Check the new rule against the others and the skills. Report each contradiction; the user decides.
- Prefer changing or removing a rule over adding one. The file stays short.
- The file may be a link: edit the file it points to and leave the link in place. Tell the user where that file is, since the change still has to be committed there.
