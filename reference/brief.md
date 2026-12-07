# The brief

Before every merge the person reads a **brief** and approves. One comment on the merge request, first line `[flow] brief`, written in the person's language, in six parts:

1. **One sentence**: what a user can now do, or which behaviour changed.
2. **Where it sits on the map**: the feature's sequence diagram from the system map, with the steps this ticket changed marked. Show before and after when the flow changed; write "no flow changes" when it did not.
3. **The business rule** it carries out, in plain words, linked to its place in the requirements file. Tie a concept outside the person's field to one inside it.
4. **How to try it**, in three steps or fewer, in the person's own folder.
5. **What the review found** and what became of each finding.
6. **Where to look**: the one or two places most likely to be wrong or hardest to undo.

The person's approval says two things: the behaviour is what they wanted, and the business rule was understood. Whether the code is right is the job of the review and the check command.

Show the brief to the person in the conversation as well as posting it; then wait. When they approve, post `[flow] approved` with the date. When they do not, record what they said as a `[flow] answer` on the ticket and hand the work back to the implementing session.
