# Table scenarios

Each scenario is a snapshot of the tracker and the row of the dispatch table (`skills/dispatch/SKILL.md`) a fresh dispatching session must reach from it, with the label that results (`reference/tracker-state.md`, Transitions). No skill reads this file. After changing the table or the transitions, read every scenario against them; one that no longer lands on its row is a hole.

One ticket is in progress in each; the rest of the feature is closed or not started.

| # | Snapshot | Row | Label afterwards |
| --- | --- | --- | --- |
| 1 | `ready-for-agent`, every blocker closed, nothing in progress | **Start** | `flow:in-progress` after a `[flow] ready-check` that passes; `needs-info` when it fails |
| 2 | `flow:in-progress`, `[flow] ready-check` passed, no report, the implementer is running | wait for it | unchanged |
| 3 | `flow:in-progress`, `[flow] ready-check` passed, no report, no implementer is running (the session was cleared or replaced) | continue the ticket with a new implementer | unchanged |
| 4 | `flow:in-progress`, `[flow] report` posted, no review | **Review** | unchanged |
| 5 | `flow:in-progress`, `[flow] review 1` posted, no `[flow] fixes 1` | hand the findings to the implementer | unchanged |
| 6 | `flow:in-progress`, `[flow] fixes 1` posted, no `[flow] verified` after it | verify | unchanged |
| 7 | `flow:in-progress`, verified, conditions 1 to 6 hold, no brief | **Brief** | `flow:waiting-for-person` |
| 8 | `flow:waiting-for-person`, `[flow] brief` posted, no question open, no `[flow] approved` | show the brief to the person | unchanged when approved; `flow:in-progress` when not |
| 9 | `flow:waiting-for-person`, `[flow] approved` posted, merge request open (the session stopped before the merge) | **Merge** | the ticket closes |
| 10 | `flow:waiting-for-person`, a `[flow] question` with no answer, no report | put the question to the person | `flow:in-progress` after `[flow] answer`; then scenario 3 |
| 11 | `flow:waiting-for-person`, a `[flow] question` with no answer, `[flow] report` posted | put the question to the person | `flow:in-progress` after `[flow] answer` |
| 12 | `flow:in-progress`, the person did not approve: `[flow] review 2` is newer than the brief, no `[flow] fixes 2` | hand the findings to the implementer | unchanged |
| 13 | `flow:in-progress`, `[flow] fixes 2` verified, conditions 1 to 6 hold, the only brief is older than `[flow] review 2` | **Brief** | `flow:waiting-for-person` |
| 14 | nothing in progress, the next ticket is `ready-for-human` and other tickets wait on it | **stop** | unchanged |
| 14a | nothing in progress, every open ticket of the feature is `ready-for-human` | tell the person the feature is ready for `wrap-up` | unchanged |
| 15 | every ticket of the feature is closed | tell the person the feature is ready for `wrap-up` | none |
| 16 | `flow:in-progress`, the latest `[flow] report` says `not finished` (the check command kept failing) | **stop** | unchanged; a later `[flow] report` saying `done` leads to **Review** |
| 17 | `flow:in-progress`, `[flow] report` and `[flow] review 1` posted, then a comment with no marker, newer than every marker | take it as the person's points: `[flow] review 2` | unchanged |
| 18 | a ticket with no parent, `ready-for-agent`, nothing in progress | **Start**, with the main branch as its base branch | `flow:in-progress` |
| 19 | a ticket with no parent, closed, its merge request merged into the main branch | tell the person it is done; the release merge request is open and lists it | none |

Scenarios 3, 9, 10 and 11 are the holes found on 2026-12-07 by tracing the table; 8, 12 and 13 cover a brief that is not approved, which had no row. 3 and 17 to 19 date from 2026-12-15: one in-progress label, a change the person asks for, a ticket with no parent.
