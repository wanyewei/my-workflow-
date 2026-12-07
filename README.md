# dev-workflow

A ticket-driven development workflow for coding agents, packaged as a Claude Code plugin so every project uses the same one.

Status: skeleton only. The workflow itself is still being designed.

## Layout

- `.claude-plugin/`: what makes this folder a plugin (and a one-plugin marketplace).
- `skills/`: one folder per skill, each with a `SKILL.md`. Commands a person types and the working rules of each role live here.
- `docs/`: reference files the skills point to.

What belongs here is the part that is the same in every project. What differs per project (its check command, where its coding standards are, how it deploys) stays in that project's own repo.

Nothing specific to one company or project goes in this repo: no hostnames, ticket numbers, account names or internal links.
