# A question for the person

Three things send a question to the person: the ticket leaves open something that changes what a user sees or a business rule, writes to an external system or changes the ticket's scope, or the ticket contradicts itself; the implementer and the review disagree on a finding; two rounds of fixes left something open.

A name, a place on the screen or an implementation detail the ticket leaves open is the implementer's to decide. It lists each in its report (`report.md`, Decided myself), and the brief shows them to the person.

## Asking

1. Post one comment per question on the ticket. First line: `[flow] question`. The comment reads on its own:
   - what is asked, with a line or two of background;
   - the options, and what each one leads to;
   - the asker's recommendation, and why.

   Every fact in the background is one you read in the file yourself: quote the file and the sentence or name. A subagent's report tells you where to look.
2. Move the ticket's label (`tracker-state.md`, Transitions).
3. **Stop.** Work on that ticket resumes once the `[flow] answer` comment exists. An implementer ends its turn here; the dispatching side continues it after the answer.

## Putting it to the person

The dispatching side brings open questions to the person one at a time, in the person's language, each with its options and the recommendation. Explain a concept outside the person's field by tying it to one inside it. Whoever receives the answer records it.

## Recording the answer

1. Post one comment on the ticket for each question answered. First line: `[flow] answer`. It names the question, says what was chosen and why, and carries exactly one of:
   - `as recommended`: the person agreed after reading the explanation;
   - `after discussion`: there was back and forth first;
   - `chose otherwise`.
2. Bring the description's Decisions up to date.
3. When a flow or a business rule changed, add the system map to the ticket's Docs to update.
4. Read the spec ticket and the descriptions of the other open tickets of this feature. Rewrite any the decision touches, each with its own `[flow] changed` comment that names the ticket the answer is on (`ticket.md`).
5. Move the ticket's label (`tracker-state.md`, Transitions), once no question on it is left open.

Done when all five are done; an answer that lives only in a conversation is lost when that session closes.

`[flow] answer` is only ever the answer to a `[flow] question`. A description rewritten for any other reason gets `[flow] changed`.
