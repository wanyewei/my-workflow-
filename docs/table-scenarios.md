# Table scenarios

Each scenario is a snapshot of the tracker and the row of the dispatch table (`skills/dispatch/SKILL.md`) a fresh dispatching session must reach from it, with the label that results (`reference/tracker-state.md`, Transitions). No skill reads this file. After changing the table or the transitions, read every scenario against them; one that no longer lands on its row is a hole.

One ticket is in progress in each; the rest of the feature is closed or not started.

| # | Snapshot | Row | Label afterwards |
| --- | --- | --- | --- |
| 1 | `ready-for-agent`, every blocker closed, nothing in progress | **Start** | `flow:implementing` after `[flow] started`; `needs-info` when the ready check fails |
| 2 | `flow:implementing`, `[flow] started` posted, no report | wait for `[flow] report` | unchanged |
| 3 | `flow:implementing`, `[flow] report` posted, no review | **Review** | `flow:in-review` |
| 4 | `flow:in-review`, `[flow] report` posted, no review (the session stopped after moving the label) | **Review** | unchanged |
| 5 | `flow:in-review`, `[flow] review 1` posted, no `[flow] fixes 1` | send the findings, wait for `[flow] fixes` | unchanged |
| 6 | `flow:in-review`, `[flow] fixes 1` posted, no `[flow] verified` after it | verify | unchanged |
| 7 | `flow:in-review`, verified, conditions 1 to 6 hold, no brief | **Brief** | `flow:waiting-for-person` |
| 8 | `flow:waiting-for-person`, `[flow] brief` posted, no question open, no `[flow] approved` | show the brief to the person | unchanged when approved; `flow:in-review` when not |
| 9 | `flow:waiting-for-person`, `[flow] approved` posted, merge request open (the session stopped before the merge) | **Merge** | the ticket closes |
| 10 | `flow:waiting-for-person`, a `[flow] question` with no answer, no report | put the question to the person | `flow:implementing` after `[flow] answer` |
| 11 | `flow:waiting-for-person`, a `[flow] question` with no answer, `[flow] report` posted | put the question to the person | `flow:in-review` after `[flow] answer` |
| 12 | `flow:in-review`, the person did not approve: `[flow] review 2` is newer than the brief, no `[flow] fixes 2` | send the findings, wait for `[flow] fixes` | unchanged |
| 13 | `flow:in-review`, `[flow] fixes 2` verified, conditions 1 to 6 hold, the only brief is older than `[flow] review 2` | **Brief** | `flow:waiting-for-person` |
| 16 | `flow:implementing`, the latest `[flow] report` says `not finished` (the check command kept failing) | **stop** | unchanged; a later `[flow] report` saying `done` leads to **Review** |
| 14 | nothing in progress, the next ticket is `ready-for-human` and other tickets wait on it | **stop** | unchanged |
| 14a | nothing in progress, every open ticket of the feature is `ready-for-human` | tell the person the feature is ready for `wrap-up` | unchanged |
| 15 | every ticket of the feature is closed | tell the person the feature is ready for `wrap-up` | none |

Scenarios 3, 9, 10 and 11 are the holes found on 2026-12-07 by tracing the table; 8, 12 and 13 cover a brief that is not approved, which had no row.
