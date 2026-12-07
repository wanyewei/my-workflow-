---
name: write-tickets
description: "Bring a feature's tickets up to ready for the dev-workflow loop: check the gates, complete each description, run the ready check."
disable-model-invocation: true
---

# Write tickets

The tickets are the only thing handed from the design to the loop. The sessions that implement them took no part in the design. This skill takes a sliced set of tickets and makes each one **ready**.

Paths below are relative to this skill's base directory. The project file is the repo's `docs/agents/workflow.md`.

## Gates

Both hold before any ticket is touched.

1. **Real data.** List every read, write and relied-on behaviour of every external system the feature touches, each marked `real data in hand` (with the date it was checked) or `not yet`. Show the list to the person. Any `not yet` stops here until it is looked up.

2. **The diagram.** The feature's sequence diagram is in the system map and the person has agreed to it. When it is missing, draw it and go through it with the person first.

## Steps

1. **Requirements file.** The feature's requirements are a Markdown file in the repo, at the place the project file names, and say what was finally decided. Write or update it now; it goes in with the first ticket's merge request or its own commit on the feature branch.

2. **Slices.** Work on tickets that already exist on the tracker. When the feature is not sliced yet, ask the person to run `/mattpocock-skills:to-tickets`, and continue once the tickets exist.

3. **Complete each description** to the checklist in `../../reference/ticket.md`. Decisions made during the design that bear on a ticket go under its Decisions; requirement-level ones as links into the requirements file.

4. **Cold read.** For each ticket, give a fresh subagent the description alone and ask it to state: what to build, what is left out, what is already decided, how each criterion is checked, which documents change, and every question it would have to ask before starting. Rewrite the description until it comes back with no questions. A question only the person can answer goes to the person, as `../../reference/question.md` describes.

5. **Ready check.** Run the five conditions in `../../reference/ticket.md` on each ticket, post the `[flow] ready-check` comment, and set the label.

6. **Order.** The order of work is each ticket's Blocked by. Read the set once more as a whole: every ticket is reachable, and none waits on a ticket outside the set without saying so.

Done when every ticket of the feature is labelled `ready-for-agent`, `ready-for-human`, or `needs-info` with the missing item named, and the person has seen the list.
