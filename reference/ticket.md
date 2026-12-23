# The ticket

A ticket can be finished by reading only that ticket. An agent that took no part in the discussion reads the description and knows, without asking anyone or reading the comments: what to build, what is left out, what is already decided, how "done" is checked, and which documents change.

## Description

Parent, What to build, Acceptance criteria and Blocked by come from the slicing skill's own template. The rest are this workflow's additions.

| Section | Holds |
| --- | --- |
| Parent | the ticket above it |
| What to build | the behaviour, as a user would see it |
| Decisions | what is settled for this ticket and why. A review does not raise these again. A decision recorded in the spec or a decision record is a link to it |
| Where on the map | which step of which diagram in the system map this ticket changes, or "no flow changes" |
| Acceptance criteria | checkboxes; each ends with how it is checked: `(unit test)`, `(browser check)` or `(person)` |
| Docs to update | every document that changes with this ticket, the system map included; "none" is written out. Before filling it in, search the repo for the words that name the behaviour this ticket changes, code comments included; list every file that states it, and the words searched for |
| Not in this ticket | what is left out; each item names the ticket that covers it, or says "will not be done" |
| Blocked by | tickets that must close first; "none" is written out |
| Model | the model suggested for the implementer |

Point to a place in code or a document by its file and a quoted sentence or name. A line number may go with it, never alone: lines move when an earlier ticket merges.

A stop condition names an event that can be seen in the diff or in a check's output, for example "an expected value of an existing test has to change".

A change to a diagram is given as the whole changed stretch of the diagram's lines, in their new order. The person is shown that same stretch. "Before this line" leaves the order open.

## The description is the current version

When the description changes, rewrite it, then post a comment saying what changed and why. Both, every time. Comments are the history.

The comment is the `[flow] answer` when the change answers a `[flow] question` (`question.md`). Otherwise its first line is `[flow] changed`, and its second line says where the change came from, exactly one of: `the person asked`, `follows the answer on #<ticket>`, `the ticket was wrong` followed by what showed it (the ready check, the implementer, the review), `wording only`. One origin per comment: a rewrite with two origins is two comments.

A change the ticket makes to a flow or a business rule is written to the system map, in the ticket's own merge request. A closed ticket is history; the system map is what the system does now.

## Ready

All six hold before a ticket is **ready**:

1. The description holds no unanswered question.
2. Every ticket under Blocked by is closed.
3. Real data is in hand for every external system the ticket touches.
4. Docs to update is filled in, with the words searched for.
5. Every acceptance criterion says how it is checked, and that kind of check can see what the criterion asks.
6. Every file, test, check and locale key the description names was opened on the base branch's tip and is what the description says, and the description's points were read against each other.

The dispatching side checks these before it starts a ticket, and posts the result as a `[flow] ready-check` comment, one line per condition; the line for condition 6 lists each name looked up and where it was found. For a ticket that fails one, the comment names what is missing.

## Checkboxes

The dispatching side ticks the boxes. It ticks a box once the report's Criteria names what checked that criterion and the review has found that check and read it (`review.md`, round 1). A `(person)` box is ticked when the person approves the brief, which lists those criteria and how to check each. An unticked box blocks the merge.
