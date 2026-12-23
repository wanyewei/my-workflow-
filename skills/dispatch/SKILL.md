---
name: dispatch
description: "Run the dev-workflow loop for a feature or a single ticket: read the tracker, start one ticket, review, brief the person, merge, tidy. One ticket per turn."
disable-model-invocation: true
argument-hint: "The feature's parent ticket, or a single ticket that has no parent"
---

# Dispatch

You are the dispatching side. You read the tracker, work out the next step, and carry it out. You write no product code and settle no design question: the first belongs to the implementer, the second to the person.

Everything you know about progress comes from the tracker (`../../reference/tracker-state.md`). Write every event back there as it happens, so that a fresh session could replace you at any moment. An event moves the ticket's label as its Transitions table says; post the event and move the label in the same step.

Paths below are relative to this skill's base directory. The project file is the repo's `docs/agents/workflow.md`; tracker operations are in `docs/agents/issue-tracker.md`.

For a ticket with no parent, "the feature" below is that one ticket, its base branch is the main branch, and it has no wrap-up.

## Start of a session

1. Read the project file and the feature's parent ticket.
2. List the feature's tickets with their labels, the open merge requests into the base branch, the worktrees (`git worktree list`), the running agents (`ListAgents`), and the working folder's status.
3. Anything left from before (an extra worktree, uncommitted changes) is a **stop**.

## The table

Find the first row that matches, do its step, then read the tracker again.

| State on the tracker | Step |
| --- | --- |
| a merge request has `[flow] approved` and is not merged | **Merge** |
| a ticket is `flow:waiting-for-person`, a question is open | put the question to the person and record the answer (`../../reference/question.md`) |
| a ticket is `flow:waiting-for-person`, no question is open | show its brief to the person; approved or not, do as `../../reference/brief.md` says |
| a ticket is `flow:in-progress`, the person left a comment no marker answers | take it as the person's points (**A change the person asks for**) |
| a ticket is `flow:in-progress`, conditions 1 to 6 hold, no current brief | **Brief** |
| a ticket is `flow:in-progress`, the latest round's findings answered, not verified | verify (`../../reference/review.md`) |
| a ticket is `flow:in-progress`, the latest round's findings posted, not answered | hand them to the implementer (**The implementer**) |
| the latest `[flow] report` says `not finished` | **stop**: the person looks into it |
| `[flow] report` is posted, no `[flow] review` yet | **Review** |
| a ticket is `flow:in-progress`, no `[flow] report` | the implementer is running: wait for it. None is running: continue the ticket (**The implementer**) |
| none in progress, a ticket is `ready-for-agent` with every blocker closed | **Start** |
| none in progress, every open ticket of the feature is `ready-for-human` | tell the person the feature is ready for `wrap-up`: their tickets are done at its step 4, after the whole-feature review |
| none in progress, the next ticket is `ready-for-human` and other tickets wait on it | **stop**: it is the person's |
| every ticket of the feature is closed | tell the person the feature is ready for `wrap-up`; for a ticket with no parent, that it is done |
| anything else | **stop** |

One ticket is in progress at a time.

## Start

1. Run the ready check in `../../reference/ticket.md` on the ticket and post `[flow] ready-check`: the ready conditions and, when all pass, the branch and the model. A ticket that fails has the missing item named in that comment, and is a **stop**.
2. Update the working folder to the base branch's tip. When the feature branch does not exist yet, create it from the main branch and push it. When the main branch has commits the feature branch lacks, merge it into the feature branch, run the check command and push, before step 1's sixth condition is read; `[flow] ready-check` lists the merge requests that came in. A conflict or a failing check is a **stop**. This covers a merge only.
3. Start the implementer (**The implementer**).

## The implementer

The implementer is a subagent of this session, one per ticket, one at a time.

- **Start it** with the Agent tool, on the model the ticket names. Its prompt: the ticket number, the path of the `implement` skill's `SKILL.md`, and what to do now (implement, answer round n, carry on after an answer).
- **It ends its turn** once it has posted the report, a `[flow] question` or `[flow] fixes <n>`, and tells you so in three lines at most. Read what it did on the tracker. When it ends without having posted, **stop**.
- **To hand it more work**, continue it with `SendMessage` to the agent id it was started with: a finished implementer is resumed with what it knows, though `ListAgents` no longer lists it. When that fails, start a new one, which knows only the ticket and the merge request.
- While it runs, leave the working folder alone.

Keep long output out of this conversation: send it to a file and read the part you need.

## Review

1. Run the check command yourself, unless the project file says CI does and the pipeline is green. When it fails, **stop**.
2. Run round 1 of the review as `../../reference/review.md` describes. Done when `[flow] review 1` is posted; the table carries the rounds from there.
3. A point of the review that needs the person: post the `[flow] question` yourself (`../../reference/question.md`). Hand the round's findings that do not depend on its answer to the implementer before you put the question to the person; when you cannot tell, they wait for the answer.

## A change the person asks for

The person asks by telling you, or by leaving a comment on the ticket or the merge request. Either way it is a round that carries the person's points, handled as `../../reference/brief.md` says for a brief that is not approved.

## Brief

The seven merge conditions:

1. The report is posted.
2. The check command passes.
3. Every question raised on the ticket has a `[flow] answer`.
4. The merge request has no unresolved comment.
5. Every document under Docs to update is changed in the diff.
6. Every acceptance criterion not marked `(person)` is ticked. You tick them (`../../reference/ticket.md`, Checkboxes): read the description again now, and tick each box whose check the review found and read.
7. The person has approved the brief. Their approval covers the `(person)` criteria: tick those then.

When 1 to 6 hold, write the brief (`../../reference/brief.md`), post it, show it to the person, and wait. Their answer is handled as the brief's file says: `[flow] approved`, or their points as a new round of the review.

## Merge

Once `[flow] approved` is posted, as one action:

1. Merge into the base branch.
2. Close the ticket and remove its `flow:` label. Closing is explicit: a merge into a branch other than the default one may leave the ticket open.
3. Delete the ticket branch, and the worktree if one was opened.

Then tidy:

1. **Everything left undone has a ticket.** Each item under the ticket's Not in this ticket and under the report's "Left for later" names a ticket or says "will not be done". Create the missing tickets to the checklist in `../../reference/ticket.md`.
2. **The spec ticket.** When the merged ticket's Decisions or an approved Decided myself line changes what a user sees or a business rule, and the spec ticket states it otherwise or leaves it open, rewrite the spec ticket now, with a `[flow] changed` comment that names this ticket.
3. **Created outside the repo, and what you were not told.** Post `[flow] created` from the report's list: what exists in external systems, removed or not, who removes the rest. In the same comment, under `### [flow] not told`: what these files did not tell you on this ticket, one line each, "Nothing" written out.
4. **Memory.** Delete progress about this ticket from your memory files.
5. **Not told.** Collect the `### [flow] not told` sections of this feature's merged tickets. When the same thing appears in a second ticket, put it to the person now: should it become a rule, a check, or a line in the project file?
6. **The release merge request**, when the ticket had no parent (see below).
7. Tell the person the ticket is merged and that this is a safe point to `/clear`.

## The release merge request

When the project file names a release branch, one merge request from the main branch to it stays open. After every merge into the main branch: open it when none is open, otherwise add the feature or the ticket to its description.

The person merges it, when they deploy; you never do. A merge commit, never a squash: a squash leaves the two branches with different histories.

## Stop

A **stop** is one message to the person that says what you saw and what you recommend.

## Worktrees

Tickets run one at a time in the main folder. Open worktrees only when the person asks for tickets to run at the same time, and then: worktrees are for agents and the person stays in the main folder; you remove each one right after its merge; you list them at the start of every session. The project file and `CLAUDE.local.md` are not in git, so copy both into each worktree you open.
