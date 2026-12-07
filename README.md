# dev-workflow

A ticket-driven development loop for coding agents, packaged as a Claude Code plugin.

Two flows and one hand-over between them:

| | Design to tickets | The loop |
| --- | --- | --- |
| Skills | mattpocock/skills, unchanged | this plugin |
| Led by | the person | the agent, with fixed points where the person comes in |
| Produces | tickets labelled ready | merged code |

The only thing handed across is a ticket that can be finished by reading only that ticket.

## Skills

| Skill | When |
| --- | --- |
| `/dev-workflow:setup-project` | once per repo: check command, project file, labels, system map |
| `/dev-workflow:dispatch` | run the loop: one ticket at a time, review, brief, merge, tidy |
| `dev-workflow:implement` | started by `dispatch` in its own window, one per ticket |
| `/dev-workflow:wrap-up` | after the last ticket: whole-feature review, merge to main, retro |

## Requires

- [mattpocock/skills](https://github.com/mattpocock/skills). Design to tickets is its flow, used as it is: `wayfinder` when the work is big, `grill-with-docs` with `research` and `prototype` feeding it, `to-spec`, `to-tickets`. The loop also uses its `code-review`, `retro` and `pr`. Run its setup skill in the repo first.
- An issue tracker with a command-line client (`gh` or `glab`).
- macOS Terminal, for `scripts/launch.sh` and `scripts/close.sh`. `scripts/wait.sh` runs anywhere.

## Install

```
/plugin marketplace add wanyewei/my-workflow-
/plugin install dev-workflow@dev-workflow
```

## Layout

- `skills/`: the four skills.
- `reference/`: what several skills share: ticket checklist, tracker labels and markers, report, review, question, brief, system map, project file template.
- `scripts/`: open a session in its own window, wait for a marker, close the window.
- `docs/decisions.md`: every rule with the concrete failure behind it. A rule with no failure behind it does not go in.
- `docs/table-scenarios.md`: tracker snapshots and the row of the dispatch table each must reach. Read it against the table whenever the table changes.
- `docs/flow.zh-Hant.html`: the whole flow as diagrams, in Traditional Chinese. Open it in a browser.

Nothing specific to one company or project goes in this repo: no hostnames, ticket numbers, account names or internal links.
