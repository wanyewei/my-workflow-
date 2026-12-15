# The brief

Before every merge the person reads a **brief** and approves. One comment on the merge request, first line `[flow] brief`, written in the person's language, in seven parts:

1. **One sentence**: what a user can now do, or which behaviour changed.
2. **Where it sits on the map**: the feature's sequence diagram from the system map, with the steps this ticket changed marked. Show before and after when the flow changed; write "no flow changes" when it did not.
3. **The business rule** it carries out, in plain words, as the system map states it. Tie a concept outside the person's field to one inside it.
4. **How to try it**, in three steps or fewer, in the person's own folder. Then every acceptance criterion marked `(person)`, each with the steps that check it.
5. **What the review found** and what became of each finding.
6. **What the session decided itself**: every line of the report's Decided myself, in plain words. "Nothing" is written out.
7. **Where to look**: the one or two places most likely to be wrong or hardest to undo.

The person's approval says four things: the behaviour is what they wanted, the business rule was understood, what the session decided itself stands, and every `(person)` criterion is met. Whether the code is right is the job of the review and the check command.

Show the brief to the person in the conversation as well as posting it; then wait. When they approve, tick the `(person)` boxes and post `[flow] approved` with the date.

When they do not, their points become a round of the review (`review.md`): post each as a comment on the merge request, on the line it is about when it has one, and post the summary as `[flow] review <n>`, saying it carries the person's points. The work then goes back to the implementer as any round does, and a new brief is written once the fixes are verified. When a point changes a decision, rewrite the ticket's description as well (`ticket.md`).

A change the person asks for before any brief exists is handled the same way.
