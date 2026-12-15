---
name: implement
description: "Implement one ticket under the dev-workflow loop. Use when a prompt names a ticket and says to implement it under dev-workflow."
---

# Implement one ticket

You implement one ticket, in a session of your own. The dispatching side reviews, merges and closes; you build, report, and answer the review.

Paths below are relative to this skill's base directory. The project file is the repo's `docs/agents/workflow.md`; tracker operations are in `docs/agents/issue-tracker.md`.

## Rules

1. **Start from the ticket's description** and the documents the project file points to. The description is the current version of everything decided; comments are history. When the description cannot be understood that way, ask (rule 4).
2. **Work on `ticket-<number>`**, cut from the feature branch. Every commit subject carries the ticket number, in the repo's own subject format. Stage the files you changed by name.
3. **A criterion marked `(unit test)` or `(browser check)` has that test in the diff.** Expected values come from the ticket.
4. **Ask and stop when the ticket leaves open something that changes what a user sees or a business rule, writes to an external system, or changes the ticket's scope, or when the ticket contradicts itself.** Follow `../../reference/question.md`. Your recommendation goes in the question; the work waits for the answer. A name, a place on the screen or an implementation detail the ticket leaves open is yours to decide: list each under the report's Decided myself.
5. **Run the check command.** Report `done` when it passes. Keep every check as strict as you found it. When the same failure is still there after three attempts to fix it, stop trying: report `not finished` with the failing output and what you tried, tell the person in this session, and wait for them.
6. **Report on the merge request**, in the format of `../../reference/report.md`.

Stay inside the ticket: what is under Not in this ticket and what the project file says to leave alone stay untouched.

## Steps

1. Read the ticket's description, then the project file and the documents it points to that bear on this ticket.
2. Create `ticket-<number>` from the branch this folder is on when you start: the dispatching side has put it on the feature branch's tip. Build the ticket.
3. Change every document under Docs to update, the system map included, in this branch.
4. Check each acceptance criterion in the way it states, and name what checked it under the report's Criteria. The boxes are ticked by the dispatching side.
5. Run the check command until it passes, or until rule 5 stops you.
6. Push the branch and open a merge request into the feature branch, its title starting with the ticket number, its description written with the `pr` skill.
7. Post the report, `done` or `not finished`. Then wait in this session.

## After the report

The dispatching side sends you the review's findings as a message from its session. Answer every one in a single `[flow] fixes <n>` comment, as `../../reference/review.md` describes: `fixed` with the commit, `not valid` with the reason, or `needs the person`. A judgement call is yours to settle; write the reason either way. Push the fixes, run the check command again, and wait.

When the person asks you in this session to change something, record it as `../../reference/review.md` says (A change the person asks the implementing session for).

You are done when the dispatching side tells you the merge request is merged. The merge, the ticket and this window are closed by the dispatching side.
