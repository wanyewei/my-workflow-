---
name: wrap-up
description: "Close out a feature after its tickets are merged: reconcile, review the whole feature, the person's steps, merge to main, retro."
disable-model-invocation: true
argument-hint: "The feature's parent ticket"
---

# Wrap up a feature

The last turn of the loop. Take the steps in order; each has to be done before the next starts.

Paths below are relative to this skill's base directory. The project file is the repo's `docs/agents/workflow.md`; tracker operations are in `docs/agents/issue-tracker.md`.

## Steps

1. **Reconcile.** Every child ticket listed on the parent is closed, or says where it moved. Tickets labelled `ready-for-human` stay open until step 4. Done when you can show the person the list with a state beside each.

2. **Review the whole feature.** Open the merge request from the feature branch to the main branch. Run round 1 of the review as `../../reference/review.md` describes, with the main branch as the fixed point, and the spec ticket together with the system map as the spec. This review looks for what no single ticket could show: terms and patterns that disagree across tickets, and a spec or a system map that no longer matches the code. What this review needs the person to decide is a `[flow] question` on the spec ticket, answered there (`../../reference/question.md`); it moves no label, and a ticket written from the answer links to it. Done when `[flow] review 1` is posted on that merge request.

3. **Findings become tickets**, written to the checklist in `../../reference/ticket.md`, and go through the loop: ask the person to run `/dev-workflow:dispatch`. When they are merged, verify them on the feature's merge request (`../../reference/review.md`, Verification).

4. **The person's tickets.** Tickets labelled `ready-for-human` (manual testing, deployment) are the person's. They are done now, on the feature branch as step 3 left it, so what the person tests is what gets merged. List them, with what each needs, and wait.

5. **Merge to the main branch** once the person says so. Then see to the release merge request, as the `dispatch` skill describes it.

6. **Retro**, with the person. Gather, by marker, for every ticket of the feature, and for every ticket with no parent that closed since the previous retro:
   - every line under `### [flow] not told`, the implementer's and the dispatching side's;
   - every `[flow] answer`, counted as `as recommended`, `after discussion`, `chose otherwise`;
   - every `[flow] changed` that says the person asked for it, and apart from them every one that says the ticket was wrong;
   - the number of fix rounds, and apart from them the rounds that carried the person's points.

   Write them as one numbered list and show it to the person. Ask them to run `/mattpocock-skills:retro` on this feature with that list as its starting candidates. The retro is finished when no entry on the list lacks a written outcome, "nothing, because…" included.

   Then, from the counts, ask the person three things: whether the line between what a session asks and what it decides itself (`../../reference/question.md`) should move, whether every brief should still be approved, and which step of this feature cost them more than it was worth.

7. **Apply and tidy.** Carry out the outcomes. Cut your memory of this feature down to a few lines that point at the spec ticket and the system map. Close the spec ticket.
