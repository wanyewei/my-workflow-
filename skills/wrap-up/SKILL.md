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

1. **Reconcile.** Every child ticket listed on the parent is closed, or says where it moved. Done when you can show the person the list with a state beside each.

2. **Review the whole feature.** Open the merge request from the feature branch to the main branch. Run one full review as `../../reference/review.md` describes, with the main branch as the fixed point and the requirements file as the spec. This review looks for what no single ticket could show: terms and patterns that disagree across tickets, and requirements that no longer match the code.

3. **Findings become tickets.** Each goes through `write-tickets` to ready and through `dispatch`. Return here when they are merged, and verify them on the feature's merge request.

4. **The person's tickets.** Tickets labelled `ready-for-human` (manual testing, deployment) are the person's. List them, with what each needs, and wait.

5. **Merge to the main branch** once the person says so.

6. **Retro**, with the person. Gather, by marker, for every ticket of the feature:
   - every line under `### [flow] not told`;
   - every `[flow] answer`, counted as `as recommended`, `after discussion`, `chose otherwise`;
   - the number of fix rounds;
   - every time the dispatching side stopped, and why.

   Put them in one list. Give every entry exactly one written outcome:

   | Outcome | When |
   | --- | --- |
   | an automated check | a fixed pattern a linter or test can catch; preferred over a rule |
   | a change to a standard or to this workflow | a judgement call that will come up again; states the failure behind it; the person approves |
   | a change to the ticket checklist or the project file | the ticket or the project file did not say it |
   | nothing | with the reason: happened once, cannot happen again |

   Done when no entry lacks an outcome. Then, from the counts, ask the person whether two defaults should change: stopping for every question, and approving every brief.

   The list holds only what a session noticed. What nobody noticed is found by the review and by the person's testing.

7. **Apply and tidy.** Carry out the outcomes. Cut your memory of this feature down to a few lines that point at the requirements file and the parent ticket. When people outside the repo need the requirements, publish a copy generated from the repo file, marked with its date and "the original is in the repo". Close the parent ticket.
