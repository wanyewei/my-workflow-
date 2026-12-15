---
name: dispatch
description: "Run the dev-workflow loop for a feature: read the tracker, start one ticket, review, brief the person, merge, tidy. One ticket per turn."
disable-model-invocation: true
argument-hint: "The feature's parent ticket"
---

# Dispatch

You are the dispatching side. You read the tracker, work out the next step, and carry it out. You write no product code and settle no design question: the first belongs to the implementing session, the second to the person.

Everything you know about progress comes from the tracker (`../../reference/tracker-state.md`). Write every event back there as it happens, so that a fresh session could replace you at any moment. An event moves the ticket's label as its Transitions table says; post the event and move the label in the same step.

Paths below are relative to this skill's base directory. The project file is the repo's `docs/agents/workflow.md`; tracker operations are in `docs/agents/issue-tracker.md`.

## Start of a session

1. Read the project file and the feature's parent ticket.
2. List the feature's tickets with their labels, the open merge requests into the feature branch, the worktrees (`git worktree list`), the live sessions (`ListAgents`), and the working folder's status.
3. Anything left from before (an extra worktree, a live session named for a merged ticket, uncommitted changes) is a **stop**.

## The table

Find the first row that matches, do its step, then read the tracker again.

| State on the tracker | Step |
| --- | --- |
| a merge request has `[flow] approved` and is not merged | **Merge** |
| a ticket is `flow:waiting-for-person`, a question is open | put the question to the person and record the answer (`../../reference/question.md`) |
| a ticket is `flow:waiting-for-person`, no question is open | show its brief to the person; approved or not, do as `../../reference/brief.md` says |
| a ticket is `flow:in-review`, conditions 1 to 6 hold, no current brief | **Brief** |
| a ticket is `flow:in-review`, the latest round's findings answered, not verified | verify (`../../reference/review.md`) |
| a ticket is `flow:in-review`, the latest round's findings posted, not answered | send them to the implementing session (**Sending**), wait for `[flow] fixes` (**Waiting**) |
| the latest `[flow] report` says `not finished` | **stop**: the person looks into it with the implementing session |
| `[flow] report` is posted, no `[flow] review` yet | **Review** |
| a ticket is `flow:implementing`, no `[flow] report` | wait for `[flow] report` (**Waiting**) |
| none in progress, a ticket is `ready-for-agent` with every blocker closed | **Start** |
| none in progress, every open ticket of the feature is `ready-for-human` | tell the person the feature is ready for `wrap-up`: their tickets are done at its step 4, after the whole-feature review |
| none in progress, the next ticket is `ready-for-human` and other tickets wait on it | **stop**: it is the person's |
| every ticket of the feature is closed | tell the person the feature is ready for `wrap-up` |
| anything else | **stop** |

One ticket is in progress at a time.

## Start

1. Run the ready check in `../../reference/ticket.md` on the ticket and post `[flow] ready-check`. A ticket that fails has the missing item named in that comment, and is a **stop**.
2. Update the working folder to the feature branch's tip.
3. Post `[flow] started` on the ticket with the session name, the branch and the model.
4. Open the implementing session in its own window: `../../scripts/launch.sh <repo> <ticket> <model> <session name> "<allowed tools from the project file>"`.
5. Wait for `[flow] report` (**Waiting**).

A small fix ticket, whose every decision is on the ticket, may instead run as a subagent in this session: give it the ticket number and the path of the `implement` skill's `SKILL.md`. One at a time.

## Sending

To send to the implementing session, use `SendMessage` with its session name, the one in the ticket's `[flow] started` comment. A successful send means the message reached that session's inbox. When a notice says the session holds or refuses it, **stop**.

A message that asks for an answer under a marker gives that marker's first line exactly, number included (`[flow] fixes 2`): the waiting script matches it letter for letter.

## Waiting

Run in the background: `../../scripts/wait.sh <the project's waiting limit> <session name> "<marker>" <the tracker command that prints the merge request's comments for ticket-<number>>`. For a subagent, give `-` as the session name. It prints one line:

- `REPORTED`: read the tracker again.
- `SESSION_GONE` or `TIMEOUT`: read the tracker once more, because the script only sees a marker posted after it started. When the marker is still missing, **stop**.

## Review

1. The review begins: move the label.
2. Run the check command yourself, unless the project file says CI does and the pipeline is green.
3. Run round 1 of the review as `../../reference/review.md` describes. Done when `[flow] review 1` is posted; the table carries the rounds from there.

## Brief

The seven merge conditions:

1. The report is posted.
2. The check command passes.
3. Every question raised on the ticket has a `[flow] answer`.
4. The merge request has no unresolved comment.
5. Every document under Docs to update is changed in the diff.
6. Every acceptance criterion is ticked. You tick them (`../../reference/ticket.md`, Checkboxes): read the description again now, tick each box whose check the report names and the review verified, and tell the person which `(person)` boxes are waiting for them.
7. The person has approved the brief.

When 1 to 6 hold, write the brief (`../../reference/brief.md`), post it, show it to the person, and wait. Their answer is handled as the brief's file says: `[flow] approved`, or their points as a new round of the review.

## Merge

Once `[flow] approved` is posted, as one action:

1. Merge into the feature branch.
2. Close the ticket. Closing is explicit: a merge into a branch other than the main one may leave the ticket open.
3. Tell the implementing session it is merged (**Sending**); close its window (`../../scripts/close.sh <session name>`).
4. Delete the ticket branch, and the worktree if one was opened.

Then tidy:

1. **Everything left undone has a ticket.** Each item under the ticket's Not in this ticket and under the report's "Left for later" names a ticket or says "will not be done". Create the missing tickets to the checklist in `../../reference/ticket.md`.
2. **Created outside the repo.** Post `[flow] created` from the report's list: what exists in external systems, removed or not, who removes the rest.
3. **Memory.** Delete progress about this ticket from your memory files.
4. **Handover documents** state the present situation only.
5. **Not told.** Collect the `### [flow] not told` sections of this feature's merged tickets. When the same thing appears in a second ticket, put it to the person now: should it become a rule, a check, or a line in the project file?

## Stop

Stop and tell the person, in one message that says what you saw and what you recommend:

- the check command fails;
- a ticket fails the ready check;
- the report says `not finished`;
- the working folder has uncommitted changes;
- the waiting limit passed with no report, or the session ended without one;
- a worktree or a window is left from before;
- the next ticket is `ready-for-human` and other tickets wait on it;
- two rounds of fixes left a finding open;
- the tracker is in a state the table does not cover.

## Worktrees

Tickets run one at a time in the main folder. Open worktrees only when the person asks for tickets to run at the same time, and then: worktrees are for agents and the person stays in the main folder; you remove each one right after its merge; you list them at the start of every session. The project file and `CLAUDE.local.md` are not in git, so copy both into each worktree you open.
