# The review

Every ticket, whatever its size, gets one full review before its merge. After fixes, only the fixes are verified.

## Round 1: the full review

1. Run the two-axis review (the `code-review` skill) with the base branch as the fixed point, so the diff is this ticket's own. A diff that changes only documents and code comments and is 30 lines or fewer is read on both axes by the dispatching side itself, without subagents; the summary says so. Standards sources: the files the project file lists. Spec source: the ticket's description. For the whole-feature review at the wrap-up, the fixed point is the main branch and the spec source is the spec ticket together with the system map.
2. Each finding quotes the sentence it breaks: the line of the standard, or the line of the ticket. Send back any finding that quotes nothing.
3. Where the project has no written standard, the standards axis reports the ticket's requirements and the smell baseline only. It infers no house style.
4. The standards axis compares the diff with what the base branch already holds. A concept that has a name or a pattern there and gets a different one in this diff is a judgement call.
5. When the diff touches a Mermaid block, render every diagram it changed. One that fails to render is a hard finding.
6. **The spec axis reads the check behind every acceptance criterion.** For each criterion it finds the check the report's Criteria names and reads it: the check exists, and it tests what the criterion says. A criterion whose check is missing or tests something else is a hard finding.
7. **The spec axis searches the whole repo for sentences the diff made wrong.** It takes the words the report searched for, adds its own for the behaviour the diff changed, and searches documents and code comments, the files outside the diff included. A sentence that now says something false is a finding; it quotes that sentence. The fix prefers one place that states the rule and pointers to it from the others, over correcting every copy.
8. **A finding that asks for one value or API in place of another says the two are equivalent and how that was checked** (for a colour: what each resolves to in every colour scheme). When it cannot be checked, the point is asked as a question in the comment, and is no finding.
9. **Check every finding against the ticket's Decisions and its `[flow] answer` and `[flow] changed` comments before posting; for a ticket with a parent, against the spec ticket's decisions as well.** Drop what is already decided, and say in the summary how many were dropped and which decision covered each.
10. Post each remaining finding as a comment on the line it is about. Post the summary as one comment, first line `[flow] review 1`: the count per axis, then one line per finding, hard violations apart from judgement calls.

## The implementer's answer

It answers every finding in one comment, first line `[flow] fixes <n>`, each with exactly one of:

- `fixed`, with the commit;
- `not valid`, with the reason. A normal outcome: reviewers misread;
- `needs the person`: asked as a question (`question.md`).

A judgement call is the implementer's to settle, fix or decline, with its reason written down. It goes to the person only when the two sides still disagree after that.

## Verification

Verify the fixes only: is each finding dealt with as its answer says, did a fix break something else, does the check command pass. Run no second full review.

Post `[flow] verified` with each finding's outcome, and resolve the line comments that are settled.

Two rounds of fixes at most. Whatever is still open after the second goes to the person as questions. A round that carries the person's points (`brief.md`) does not count towards the two.

Done when the merge request has no unresolved comment.
