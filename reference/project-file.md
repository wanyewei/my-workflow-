# Workflow: this project

Everything that differs per project. When this file and the workflow disagree, this file wins.

## Checks

- **Check command**: `<one command that runs every check, browser checks included>`
- **CI**: `<runs the check command on every merge request>` or `none: the dispatching side runs the check command itself before every brief`

## Where things are

- **System map**: `<file>`
- **Standards the review reads**: `<files>`; areas with no written standard: `<areas, or none>`
- **Glossary and decision records**: see `docs/agents/domain.md`

## Tracker

- **Dispatch tracker**: `<the tracker whose ticket numbers name branches and sessions>`; operations in `docs/agents/issue-tracker.md`
- **Labels**: `needs-info`, `ready-for-agent`, `flow:in-progress`, `flow:waiting-for-person`, `ready-for-human`
- **Feature branches**: `<naming>`; main branch: `<the branch features and single tickets merge into>`; release branch: `<the branch the person deploys from, or none>`

## The person

- **The person's language**: `<language for questions and briefs>`

## Leave alone

- `<paths, systems or actions an agent asks about first>`

## Design to tickets

Read this section before talking a new request through, writing its spec, or slicing it into tickets.

The flow is the existing one: `wayfinder` when the work is big, then `grill-with-docs`, `to-spec`, `to-tickets`. During the interview, `research` answers a question of fact and `prototype` gets an external interface or an uncertain design working; their results come back into the interview before the question is settled. The spec is the ticket `to-spec` publishes. These lines add to those skills.

**Size.** After the first rough round, report which of these hold:

1. It touches an external system whose behaviour has to be looked up.
2. It is split into phases, or the estimate is over a week.
3. Several documents written by other people have to be read first.
4. The first rough round leaves big questions nobody can answer yet.

With two or more, recommend charting the work as a map of decision tickets (`wayfinder`) before the detailed interview. The person decides and starts it.

**Real data.** External means anything outside the repo whose behaviour this project does not decide: third-party services, other teams' APIs, data already in a database, content people wrote by hand.

| The feature will | Get first |
| --- | --- |
| read from an external system | actual samples of the data |
| write to an external system | what it really accepts: which fields exist, which are required, what it refuses |
| rely on a behaviour of an external system | the result of really doing it once |

Get it with `research` or `prototype`. Run read-only queries freely. Ask before a trial that writes, and list what it creates. Record with each decision the fact it rests on and the date it was checked. When the answer to a question depends on an external system, look it up before settling the question.

Before the spec is written, list every read, write and relied-on behaviour of every external system the request touches. Mark each line "real data in hand" with the date it was checked, or "not yet", and show the list to the person. The spec is written once no line says "not yet".

**The diagram.** When the design is settled, draw the feature's sequence diagram into the system map and go through it with the person. Tickets come after the person agrees to it.

**The screen.** When the request changes what a user sees, build an HTML draft of every changed screen with `prototype` and go through it with the person: what each field is called, its default, its help text, where it sits. Tickets come after the person agrees to it. The agreed draft is attached to the spec ticket and each ticket's Decisions point at it: the implementer builds the screen from it, the review compares the screen with it, and the brief of a ticket that changes the screen links it. A decision during the feature that changes the screen changes the draft first: the person confirms the new draft, it is attached to that `[flow] answer` or `[flow] changed`, and the work goes on after that. The draft is deleted at the wrap-up.

**Tickets.** Besides the slicing skill's own sections, every ticket carries:

- **Decisions**: what is settled for this ticket and why; a link when the spec or a decision record already says it.
- **Where on the map**: the step of the diagram this ticket changes, or "no flow changes".
- **Docs to update**: every document that changes with the ticket, the system map included; "none" written out. Search the repo first for the words that name the behaviour the ticket changes, code comments included; list every file that states it, and the words searched for.
- **Not in this ticket**: what is left out, each with the ticket that covers it or "will not be done".
- **Model**: the model suggested for the implementer.

Every acceptance criterion ends with how it is checked: `(unit test)`, `(browser check)` or `(person)`.

A ticket can be finished by reading only that ticket: the agent that implements it took no part in this conversation. It reads this file itself, so a ticket says only what is particular to it. The description is always the current version; a changed decision is rewritten there and noted in a comment.
