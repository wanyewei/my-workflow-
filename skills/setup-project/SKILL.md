---
name: setup-project
description: "Prepare a repo for the dev-workflow loop: one check command, the project file, labels and the system map. Run once per repo."
disable-model-invocation: true
---

# Set up a project

Prepare this repo so the loop can run in it. Explore, show the person what you found, then take the steps in order: one step, one answer, then the next. Lead each with your recommendation.

Paths below are relative to this skill's base directory.

## Steps

1. **Tracker.** `docs/agents/issue-tracker.md` and `docs/agents/domain.md` must exist. When one is missing, ask the person to run `/mattpocock-skills:setup-matt-pocock-skills`, and continue once they exist.

2. **Explore.** Read the check and test scripts the repo already has, its CI configuration, every file that says how code is written here, the glossary and decision records, any requirements documents, and any existing overview of the system. Done when you can say, for each line of `../../reference/project-file.md`, what this repo's value is or that it has none.

3. **One check command.** The repo needs a single command that runs every check, browser checks included. When the checks are spread over several commands, propose one script that runs them all and add it once the person agrees. Run it. Done when it exits clean, or the person has seen the failures and said what to do about them.

4. **CI.** Record whether CI runs the check command on every merge request and blocks the merge when it is red. When there is none, write the `none:` line in the project file and tell the person that the dispatching side will run the check command itself until CI exists.

5. **Labels.** Create each label from `../../reference/tracker-state.md` that the tracker lacks.

6. **System map.** When the repo has none, draw one from the code as `../../reference/system-map.md` describes, and go through it with the person diagram by diagram. Done when the person has agreed to each diagram.

7. **Project file.** Write `docs/agents/workflow.md` from `../../reference/project-file.md`, every placeholder filled. Keep its "Design to tickets" section whole. Show the person the draft before writing.

8. **Pointer.** In `CLAUDE.local.md` at the repo root, created when missing, add:

   ```markdown
   ## Workflow

   Check command, where the system map lives, what to leave alone, and what design, spec and tickets carry in this repo. Read before talking a request through, slicing tickets, or implementing one. See `docs/agents/workflow.md`.
   ```

9. **Keep both out of git.** The project file and the pointer are the person's own; the system map and the tracker setup files stay in the repo. Add `docs/agents/workflow.md` and `CLAUDE.local.md` to `.git/info/exclude`, which applies on this machine only. Done when `git status` lists neither. When the repo has an `AGENTS.md` and no `CLAUDE.md`, ask the person to run `/context` and confirm `AGENTS.md` still loads beside `CLAUDE.local.md`.

Finish by telling the person what is set, what is still missing (CI, written standards for some area), and that the next step for a new request is the design interview.
