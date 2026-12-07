# A question for the person

Three things send a question to the person: the implementing session finds the ticket unclear or sees two approaches that both fit; the implementing session and the review disagree on a finding; two rounds of fixes left something open.

## Asking

1. Post one comment per question on the ticket. First line: `[flow] question`. The comment reads on its own:
   - what is asked, with a line or two of background;
   - the options, and what each one leads to;
   - the asker's recommendation, and why.
2. Move the ticket's label (`tracker-state.md`, Transitions).
3. **Stop.** The session that asked waits for the answer; work on that ticket resumes once the `[flow] answer` comment exists.

## Putting it to the person

The dispatching side brings open questions to the person one at a time, in the person's language, each with its options and the recommendation. Explain a concept outside the person's field by tying it to one inside it. The person may also answer in the implementing session's window; whoever receives the answer records it.

## Recording the answer

1. Post a comment on the ticket. First line: `[flow] answer`. It says what was chosen, why, and exactly one of:
   - `as recommended`: the person agreed after reading the explanation;
   - `after discussion`: there was back and forth first;
   - `chose otherwise`.
2. Bring the description's Decisions up to date.
3. When a flow or a business rule changed, add the system map to the ticket's Docs to update.
4. Read the descriptions of the other open tickets of this feature. Rewrite any the decision touches, each with its own `[flow] answer` comment.
5. Move the ticket's label (`tracker-state.md`, Transitions), once no question on it is left open.

Done when all five are done; an answer that lives only in a conversation is lost when that session closes.
