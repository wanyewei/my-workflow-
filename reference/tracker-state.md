# Tracker state

Progress lives on the tracker. Test: a fresh dispatching session carries on from the tracker alone.

How to run each tracker operation is in the repo's `docs/agents/issue-tracker.md`.

## Labels

A ticket carries exactly one of these at a time. The label strings are in the project file; these are the defaults.

| Label | Meaning |
| --- | --- |
| `needs-info` | fails a ready condition; a comment names which |
| `ready-for-agent` | **ready**: all five ready conditions hold |
| `flow:implementing` | a session is working on it, or its report waits for the review to begin |
| `flow:in-review` | the review has begun; review, fixes or writing the brief are under way |
| `flow:waiting-for-person` | a question is open, or the brief awaits approval |
| `ready-for-human` | the work itself is the person's: manual testing, deployment |

## Transitions

This table is the only place that says which label follows which. Whoever causes the event moves the label in the same step. Elsewhere, "move the label" means: find the event here.

| From | Event | By | To |
| --- | --- | --- | --- |
| `needs-info` | the ticket is repaired and all five ready conditions hold | whoever repairs it | `ready-for-agent` |
| `ready-for-agent` | `[flow] ready-check` with a failed condition | dispatching side | `needs-info` |
| `ready-for-agent` | `[flow] started` | dispatching side | `flow:implementing` |
| `flow:implementing` | the review begins: `[flow] report` is posted and the dispatching side takes it up | dispatching side | `flow:in-review` |
| `flow:implementing`, `flow:in-review` | `[flow] question` | whoever asks | `flow:waiting-for-person` |
| `flow:waiting-for-person` | `[flow] answer`, and no question on the ticket is left open | whoever records it | `flow:in-review` when `[flow] report` is posted, otherwise `flow:implementing` |
| `flow:in-review` | `[flow] brief` | dispatching side | `flow:waiting-for-person` |
| `flow:waiting-for-person` | `[flow] approved` | dispatching side | unchanged: the ticket closes at the merge |
| `flow:waiting-for-person` | the person does not approve the brief: `[flow] review <n>` carries their points | dispatching side | `flow:in-review` |

A question is **open** while no `[flow] answer` follows it. A brief is **current** while no `[flow] review <n>` is newer than it.

## Markers

A **marker** is the fixed first line of a comment. Agents and scripts match on it; the text for people follows on the next lines.

| Marker | Posted on | By | Says |
| --- | --- | --- | --- |
| `[flow] started` | ticket | dispatching side | session name, branch, model |
| `[flow] ready-check` | ticket | dispatching side | the five conditions, each pass or fail |
| `[flow] question` | ticket | whoever asks | one question; see `question.md` |
| `[flow] answer` | ticket | whoever received it | the choice, the reason, how it was reached |
| `[flow] report` | merge request | implementing session | see `report.md` |
| `[flow] review <n>` | merge request | dispatching side | summary of round n: the review's findings, or the person's points on a brief |
| `[flow] fixes <n>` | merge request | implementing session | its answer to every finding of round n |
| `[flow] verified` | merge request | dispatching side | each finding's outcome after verification |
| `[flow] created` | merge request | dispatching side | what the ticket made in external systems, removed or not, who removes the rest |
| `[flow] brief` | merge request | dispatching side | see `brief.md` |
| `[flow] approved` | merge request | dispatching side | the person approved; when |

Inside the report, the section headed `### [flow] not told` is collected by its heading.

## Where a comment goes

| On the merge request | On the ticket |
| --- | --- |
| everything about this code: report, review, fixes, verification, brief | everything about what to build: a changed decision, questions and answers |

A review finding is a comment on the line it is about, so it can be resolved. "Every finding has an outcome" then reads: no unresolved comment is left.

## Names

- Ticket branch: `ticket-<number>`, cut from the feature branch.
- Merge request title: starts with the ticket number.
- Commit subject: carries the ticket number, in the repo's own subject format.
- Session: `<project>-<number>`; `<project>-<number>-2` when the same ticket is started again. The number is the ticket's number on the tracker the project file names for dispatch.

A session is found from its ticket's `[flow] started` comment.
