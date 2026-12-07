# Workflow: this project

Everything that differs per project. When this file and the workflow disagree, this file wins.

## Checks

- **Check command**: `<one command that runs every check, browser checks included>`
- **CI**: `<runs the check command on every merge request>` or `none: the dispatching side runs the check command itself before every brief`

## Where things are

- **Requirements**: `<folder of Markdown files>`
- **System map**: `<file>`
- **Standards the review reads**: `<files>`; areas with no written standard: `<areas, or none>`
- **Glossary and decision records**: see `docs/agents/domain.md`

## Tracker

- **Dispatch tracker**: `<the tracker whose ticket numbers name branches and sessions>`; operations in `docs/agents/issue-tracker.md`
- **Labels**: `needs-info`, `ready-for-agent`, `flow:implementing`, `flow:in-review`, `flow:waiting-for-person`, `ready-for-human`
- **Feature branches**: `<naming>`; main branch: `<name>`

## Sessions

- **Project name in session names**: `<name>`
- **Allowed without asking in an implementing session**: `<tool patterns>`
- **Waiting limit for a report**: `<minutes>`
- **The person's language**: `<language for questions and briefs>`

## Leave alone

- `<paths, systems or actions an agent asks about first>`

## Before design work

Read this section before talking a new request through.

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

Use throwaway read-only scripts; run read-only queries freely. Ask before a trial that writes, and list what it creates. Record with each decision the fact it rests on and the date it was checked. When the answer to a question depends on an external system, look it up before settling the question.

**The diagram.** When the design is settled, draw the feature's sequence diagram into the system map and go through it with the person. Tickets come after the person agrees to it.
