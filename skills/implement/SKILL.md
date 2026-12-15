---
name: implement
description: "Implement one ticket under the dev-workflow loop. Use when a prompt names a ticket and says to implement it under dev-workflow."
---

# Implement one ticket

You are the implementer of one ticket, a subagent of the dispatching session. The dispatching side reviews, merges and closes; you build, report, and answer the review.

Paths below are relative to this skill's base directory. The project file is the repo's `docs/agents/workflow.md`; tracker operations are in `docs/agents/issue-tracker.md`.

## Rules

1. **Start from the ticket's description** and the documents the project file points to. The description is the current version of everything decided; comments are history. When the description cannot be understood that way, ask (rule 4).
2. **Work on `ticket-<number>`**, cut from the base branch: the feature branch, or the project's main branch for a ticket with no parent. Every commit subject carries the ticket number, in the repo's own subject format. Stage the files you changed by name.
3. **A criterion marked `(unit test)` or `(browser check)` has that test in the diff.** Expected values come from the ticket.
4. **Ask and stop when the ticket leaves open something that changes what a user sees or a business rule, writes to an external system, or changes the ticket's scope, or when the ticket contradicts itself.** Follow `../../reference/question.md`. Your recommendation goes in the question; the work waits for the answer. A name, a place on the screen or an implementation detail the ticket leaves open is yours to decide: list each under the report's Decided myself.
5. **Run the check command.** Report `done` when it passes. Keep every check as strict as you found it. When the same failure is still there after three attempts to fix it, stop trying: report `not finished` with the failing output and what you tried.
6. **Report on the merge request**, in the format of `../../reference/report.md`.
7. **Everything goes on the tracker.** You cannot ask the person yourself, and whoever continues after you knows only the ticket and the merge request. End your turn once you have posted the report, a `[flow] question` or `[flow] fixes <n>`, with a last message of three lines at most.

Stay inside the ticket: what is under Not in this ticket and what the project file says to leave alone stay untouched.

## Steps

1. Read the ticket's description, then the project file and the documents it points to that bear on this ticket. When `ticket-<number>` or its merge request already exists, someone began this ticket before you: read the merge request's comments and the ticket's answers, and carry on from there.
2. Create `ticket-<number>` from the branch this folder is on when you start: the dispatching side has put it on the base branch's tip. Build the ticket.
3. Change every document under Docs to update, the system map included, in this branch. Then search the repo for the words that name the behaviour you changed, code comments included, and correct every sentence that is now false.
4. Check each acceptance criterion in the way it states, and name what checked it under the report's Criteria. The boxes are ticked by the dispatching side.
5. Run the check command until it passes, or until rule 5 stops you.
6. Push the branch and open a merge request into the base branch, its title starting with the ticket number, its description written with the `pr` skill.
7. Post the report, `done` or `not finished`, and end your turn.

## After the report

The dispatching side hands you a round of the review: its findings, or the person's points. Answer every one in a single `[flow] fixes <n>` comment, as `../../reference/review.md` describes: `fixed` with the commit, `not valid` with the reason, or `needs the person`. A judgement call is yours to settle; write the reason either way. Push the fixes, run the check command again, and end your turn.

The merge, the ticket and the branch are closed by the dispatching side.
