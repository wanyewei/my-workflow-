# Tracker state

Progress lives on the tracker. Test: a fresh dispatching session carries on from the tracker alone.

How to run each tracker operation is in the repo's `docs/agents/issue-tracker.md`.

## Labels

A ticket carries exactly one of these at a time. The label strings are in the project file; these are the defaults.

| Label | Meaning |
| --- | --- |
| `needs-info` | fails a ready condition; a comment names which |
| `ready-for-agent` | **ready**: all five ready conditions hold |
| `flow:in-progress` | the agents' turn: implementing, review, fixes or writing the brief |
| `flow:waiting-for-person` | the person's turn: a question is open, or the brief awaits approval |
| `ready-for-human` | the work itself is the person's: manual testing, deployment |

Which step an in-progress ticket is at is read from its markers, not from a label.

## Transitions

This table is the only place that says which label follows which. Whoever causes the event moves the label in the same step. Elsewhere, "move the label" means: find the event here.

| From | Event | By | To |
| --- | --- | --- | --- |
| `needs-info` | the ticket is repaired and all five ready conditions hold | whoever repairs it | `ready-for-agent` |
| `ready-for-agent` | `[flow] ready-check` with a failed condition | dispatching side | `needs-info` |
| `ready-for-agent` | `[flow] ready-check` with every condition passed | dispatching side | `flow:in-progress` |
| `flow:in-progress` | `[flow] question` | whoever asks | `flow:waiting-for-person` |
| `flow:waiting-for-person` | `[flow] answer`, and no question on the ticket is left open | whoever records it | `flow:in-progress` |
| `flow:in-progress` | `[flow] brief` | dispatching side | `flow:waiting-for-person` |
| `flow:waiting-for-person` | the person does not approve the brief: `[flow] review <n>` carries their points | dispatching side | `flow:in-progress` |
| `flow:waiting-for-person` | the merge: the ticket is closed | dispatching side | no label |

`[flow] approved` moves no label: the ticket closes at the merge, and loses its label there. A closed ticket carries no `flow:` label.

A question is **open** until a `[flow] answer` that names it is posted. A brief is **current** while no `[flow] review <n>` is newer than it.

## Markers

A **marker** is the fixed first line of a comment. Agents match on it; the text for people follows on the next lines.

| Marker | Posted on | By | Says |
| --- | --- | --- | --- |
| `[flow] ready-check` | ticket | dispatching side | the five conditions, each pass or fail; when all pass, also the branch and the model |
| `[flow] question` | ticket | whoever asks | one question; see `question.md` |
| `[flow] answer` | ticket | whoever received it | the answer to one `[flow] question`: which question, the choice, the reason, how it was reached |
| `[flow] changed` | ticket | whoever rewrote the description | what changed in the description and where the change came from; see `ticket.md` |
| `[flow] report` | merge request | implementer | see `report.md` |
| `[flow] review <n>` | merge request | dispatching side | summary of round n: the review's findings, or the person's points |
| `[flow] fixes <n>` | merge request | implementer | its answer to every finding of round n |
| `[flow] verified` | merge request | dispatching side | each finding's outcome after verification |
| `[flow] brief` | merge request | dispatching side | see `brief.md` |
| `[flow] approved` | merge request | dispatching side | the person approved; when |
| `[flow] created` | merge request | dispatching side | what the ticket made in external systems, removed or not, who removes the rest; then the dispatching side's own `### [flow] not told` |

A section headed `### [flow] not told`, in the report and in `[flow] created`, is collected by its heading.

A comment whose first line is no marker, newer than every marker on its ticket or merge request, is the person's.

## Where a comment goes

| On the merge request | On the ticket |
| --- | --- |
| everything about this code: report, review, fixes, verification, brief | everything about what to build: a changed decision, questions and answers |

A review finding is a comment on the line it is about, so it can be resolved. "Every finding has an outcome" then reads: no unresolved comment is left.

## Names

- **Base branch**: the branch a ticket is cut from and merged into. The feature branch for a ticket with a parent; the project's main branch for a ticket with none.
- Ticket branch: `ticket-<number>`, cut from the base branch.
- Merge request title: starts with the ticket number.
- Commit subject: carries the ticket number, in the repo's own subject format.

The ticket number is its number on the tracker the project file names for dispatch.
