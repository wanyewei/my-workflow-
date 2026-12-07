# The ticket

A ticket can be finished by reading only that ticket. An agent that took no part in the discussion reads the description and knows, without asking anyone or reading the comments: what to build, what is left out, what is already decided, how "done" is checked, and which documents change.

## Description

| Section | Holds |
| --- | --- |
| Parent | the ticket above it |
| What to build | the behaviour, as a user would see it |
| Decisions | what is settled for this ticket and why. A review does not raise these again. A requirement-level decision is a link into the requirements file |
| Where on the map | which step of which diagram in the system map this ticket changes, or "no flow changes" |
| Acceptance criteria | checkboxes; each ends with how it is checked: `(unit test)`, `(browser check)` or `(person)` |
| Docs to update | every document that changes with this ticket, the requirements file and the system map included; "none" is written out |
| Not in this ticket | what is left out; each item names the ticket that covers it, or says "will not be done" |
| Blocked by | tickets that must close first; "none" is written out |
| Model | the model suggested for the implementing session |

## The description is the current version

When a decision changes, rewrite the description, then post a `[flow] answer` comment saying what changed and why. Both, every time. Comments are the history.

A change the ticket makes to the requirements is written back to the requirements file, in the ticket's own merge request. A closed ticket is history; the requirements file is what the feature does now.

## Ready

All five hold before the label becomes `ready-for-agent`:

1. The description holds no unanswered question.
2. Every ticket under Blocked by is closed.
3. Real data is in hand for every external system the ticket touches.
4. Docs to update is filled in.
5. Every acceptance criterion says how it is checked.

Post the result as a `[flow] ready-check` comment, one line per condition. A ticket that fails one is labelled `needs-info`, and the comment names what is missing.

## Checkboxes

A box is ticked when its criterion has been checked in the way it states. A `(person)` box is ticked after the person has done it. An unticked box blocks the merge.
