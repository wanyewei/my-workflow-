# Decisions

Each decision made while designing this workflow, with the concrete failure that led to it. A rule with no failure behind it does not go in. This file is the working log; the skills and docs are written from it.

## Shape

Two flows and one hand-over between them.

| | Flow one: design to tickets | Flow two: the loop |
| --- | --- | --- |
| Holds | the existing flow, unchanged: map the work when it is big, the interview with research and prototypes feeding it, the spec, the slices | dispatch, implement, review, fix, merge, tidy; one ticket per turn of the loop, and the wrap-up as the last turn |
| Led by | the person, present throughout | the agent, following the table; the person comes in at fixed points |
| Runs on | conversation | the state on the tracker |
| Produces | tickets labelled ready | merged code |

The only thing handed from flow one to flow two is a ticket labelled ready. Preparing a project is done once per project and belongs to neither flow.

Where the person comes into the loop:

1. A ticket is waiting for the person: answer the question.
2. A criterion needs a person: do it, then tick it.
3. Before every merge: read the brief, approve.
4. The dispatching side stopped: decide what to do.
5. Something a session was not told shows up in a second ticket: decide whether it becomes a rule.
6. The wrap-up: manual testing, deployment, approving the merge to the main branch, the retro.

Flow one is an existing set of skills used as it is: `wayfinder` when the work is big, `grill-with-docs` with `research` and `prototype` feeding it, `to-spec`, `to-tickets`. This workflow adds no skill to it, only a few lines in the project file that those skills read: the size signals, real data first, the diagram walk-through, and the extra sections a ticket carries. Flow two is this workflow's own. It reuses that set's two-axis review, retro and merge request description, and does not use its dispatcher, which runs background subagents in worktrees and reviews once at the end.

An earlier draft gave flow one a skill of its own and a requirements file beside the spec. Both repeated what the existing flow already does, and the person pointed it out.

## Stage 0: preparing a project

### One check command, same name in every project

Every project has one command that runs all of its checks, browser checks included. The workflow only ever says "run the check command".

Why: a project had three separate check commands and no CI. After every ticket, whoever dispatched the work had to remember to run all three. Nothing stopped a ticket from closing when nobody remembered.

### CI runs the check command on every merge request

A red pipeline blocks the merge.

Until a project has CI, the dispatching side runs the check command itself before accepting a ticket as done. That sentence is removed for the project once CI exists.

### One project file for what differs per project

It names the check command, where the coding standards and domain docs are, and what must not be touched. When it conflicts with this workflow, the project file wins.

The project file and the pointer to it stay out of the project's git: the file is listed in `.git/info/exclude`, and the pointer is written in `CLAUDE.local.md`, listed there too. The system map, the tracker's labels and comments, and the files the existing skills' own setup writes are shared with the project as before. Decided by the person on 2026-12-07, before any run: this workflow is theirs, carried from project to project, and a project's other contributors have not agreed to it. A worktree does not get files that are not in git, so the dispatching side copies both into any worktree it opens.

### A system map in the repo

One component diagram (the browser, the server, each external system, and what each is responsible for), one sequence diagram per main feature, and the business rules, one line each. Diagrams are text, so they are versioned with the code and rendered by the tracker.

It is made once when the project is prepared. When a ticket changes a flow, the map is under that ticket's Docs to update, and the review checks it.

Why: the person had taken the project over and did not write the code. Asked to judge a finished ticket, they had no picture of the whole system to hold the change against. A map that is not kept up is worse than none, so it is tied to the tickets and the review.

## Stage 1: design

### Decide on day one whether the work is too big for one session

After the first rough round of talking a request through, the agent checks four signals and reports which ones hold:

1. It touches an external system whose behaviour has to be looked up.
2. It is split into phases, or the estimate is over a week.
3. Several documents written by other people have to be read before the talking can start.
4. The first rough round leaves big questions nobody can answer yet.

Two or more: the agent recommends charting the work as a map of decision tickets (`wayfinder`) before the detailed interview. The person decides and starts it.

Why: a request that hit all four went through one session that stayed open for a week. Its decisions ended up in four places, later ones overturned earlier ones, and every wake-up of that session carried the whole conversation. Nobody raised the question on day one. Using the map on a small request costs a few extra tickets; skipping it on a big one cost this.

The four signals come from a single case. Add to them when another request turns out bigger than it looked.

### Real data before a decision that depends on an external system

External means anything outside the repo whose behaviour the project does not decide: third-party services, other teams' APIs, data that already exists in a database, and content people wrote by hand. The last one is the easiest to miss, because it looks like the project's own data.

| The feature will | Get first |
| --- | --- |
| read from an external system | actual samples of the data, not what a document says it looks like |
| write to an external system | what that system really accepts: which fields exist, which are required, what it refuses |
| rely on a behaviour of an external system | the result of really doing it once |

How:

- Throwaway scripts, read-only first. They do not go into the product. The agent may run read-only queries on its own.
- A trial that writes to an external system is asked for first, and whatever it creates is listed so it can be cleaned up.
- The decision records the fact it rests on and the date it was checked.

Two gates:

1. During the interview: when the answer to a question depends on an external system, stop and look it up before settling that question.
2. Before the spec is written: the agent lists every read, write and relied-on behaviour of every external system the request touches, each marked "real data in hand" or "not yet". Any "not yet" blocks the spec.

Why: a way of finding tickets was decided on, and only afterwards was it found that the tracker's create and edit screens had no such field; the decision was thrown away. The rule that replaced it changed twice, the second time after looking at the real tickets. After the implementation, most of the hand-written tickets turned out not to follow the template, and the reading rules were extended three times through fix tickets.

### Walk the diagrams through before tickets are written

When the design is settled, the agent draws the feature's sequence diagram, adds it to the system map, and goes through it with the person. Tickets are written after the person agrees to it.

Why: the first time the person saw how a ticket worked was after it was built. Understanding is cheapest to build while the person is the one making the decisions; the brief before a merge then asks "did it do what we agreed", which the person can answer at once.

### One home for each kind of content

| Content | Home | Elsewhere |
| --- | --- | --- |
| What this request will build | the spec: one ticket on the tracker, written by `to-spec`, parent of the slices. Once the slices exist it is no longer edited | a copy is published for people outside the tracker only when they need to read it, marked with its date |
| What the system does now: flows and business rules | the system map in the repo, changed in the same merge request as the code | not repeated |
| Why a decision was made, what a term means | the repo's decision records and glossary, written during the interview | not repeated |
| How one ticket is carried out, what a review changed | the ticket and its comments | not repeated |
| The person's own notes | wherever they keep them | agents do not depend on them |
| The agent's project memory | links to the homes above, and facts found nowhere else | cut down to a few lines when the feature is done |

There is no requirements document beside these. Field lists and option tables live in the code and its tests.

Why: one request had its requirements in a shared online document, its decisions in tickets, in personal notes and in the agent's memory. A decision that changed three times had to be changed in every place each time. One ticket changed behaviour and the requirements document was not updated; a review found it later, and eight places had to be corrected. The memory copy grew to 33 entries, several of them "replaces entry N". The document tool could only replace the whole document, so every small edit resent all of it. That document repeated the spec, the decision records and the code; with it gone there is one place fewer to keep in step.

## Stage 2: tickets

### A ticket can be finished by reading only that ticket

An agent that took no part in the discussion reads the ticket's description and knows, without asking anyone or reading the comments: what to build, what not to build, what is already decided, how "done" is checked, and which documents to change.

Checklist for the description:

| Section | Holds |
| --- | --- |
| Parent | the ticket above it |
| What to build | the behaviour |
| Decisions | what is settled for this ticket and why; a review does not raise these again. Requirement-level decisions are linked, not copied |
| Acceptance criteria | each one says how it is checked: unit test, browser check, or a person doing it |
| Where on the map | which step of which diagram in the system map this ticket changes, or "no flow changes" |
| Docs to update | every document that changes with this ticket, the system map included; "none" is written out |
| Not in this ticket | what is left out, each item with the ticket that covers it or "will not be done" |
| Blocked by | tickets that must close first |

The description is always the current version. When a decision changes, the description is rewritten and a comment says what changed and why. Comments are the history: changes, questions and answers, the implementation report, review results.

A change the ticket makes to a flow or a business rule is written to the system map, in the ticket's own merge request. Nobody reads a closed ticket to find out what the feature does.

Ready to start, all five:

1. No unanswered question in the description.
2. Every blocking ticket is closed.
3. Real data is in hand for every external system the ticket touches.
4. Docs to update is filled in.
5. Every acceptance criterion says how it is checked.

The agent that writes the ticket checks these and comments the result. A ticket that fails one is labelled as needing information, with the missing item named.

Why: a ticket listed two documents to update and left out the requirements document, which then went stale. A ticket's first comment held a decision that its second comment withdrew; a reader had to read everything to learn which one counted. A criterion about what gets written to an external system was checked with a unit test only, because the ticket did not say how to check it. A part left out of a ticket stayed as a sentence in a comment with no ticket of its own. A review raised points that had already been decided, because the decisions were in comments it had no reason to treat as settled.

## Stage 3: one ticket

### One ticket is one branch, one merge request and one session

A feature has a feature branch. Each ticket's branch is cut from the feature branch and merged back into it through its own merge request, whose title carries the ticket number. The next ticket is cut from the feature branch after that merge. The feature branch goes to the main branch at the end of the range.

Each ticket gets a fresh session in its own window, so the person can watch it and talk to it. One ticket at a time by default. A small fix ticket whose decisions are all on the ticket may instead run as a subagent inside one worker window, one at a time.

One conversation does not carry several tickets: each turn resends the whole conversation, the earlier ticket colours the later one, and a long conversation gets summarised and loses detail.

Why: every ticket of a feature was committed straight onto one branch with no merge request and no ticket number in the commits. A later review had to be told by hand which commits belonged to which ticket, its findings were posted on the parent ticket, and there was nowhere for a failed check to block anything.

### A ticket closes when its merge request merges

All seven hold before the merge:

1. The implementation report is posted.
2. The check command passes.
3. Every decision the implementer made on its own, listed in the report, has an answer from the person.
4. The review is finished and every finding has an outcome: fixed, not valid, or moved to another ticket.
5. Every document under Docs to update is changed in the diff.
6. Every acceptance criterion is ticked; those that need a person were done by the person.

7. The person has read the brief and approved.

The dispatching side merges, then closes the ticket, closes the session's window and deletes the branch, as one action. The implementing session does not close its own ticket. Its window stays open from start to merge, so review fixes go back to the session that already read the code.

Why: tickets were closed once the report was posted and the checks passed. Decisions the implementers had made on their own were never answered, the review ran afterwards over the whole range, and a document was left stale; six fix tickets followed. Finished windows were never closed and piled up.

### A brief before every merge

A comment on the merge request, marker on the first line, in seven parts (the seventh, what the session decided itself, added 2026-12-11):

1. One sentence: what a user can now do, or which behaviour changed.
2. Where it sits on the map: the feature's sequence diagram with the changed steps marked; before and after when the flow changed, "no flow changes" when it did not.
3. The business rule it carries out, in plain words, as the system map states it. Concepts outside the person's field are tied to ones inside it.
4. How to try it, in three steps or fewer. With one ticket at a time the work is in the main folder, so the person can try it before the merge.
5. What the review found and what became of each finding.
6. The one or two places most likely to be wrong or hardest to undo.

The person's approval says the behaviour is what they wanted and the business rule was understood. Whether the code is right is the job of the review and the checks.

Revisit at a wrap-up: once the loop has run without surprises, merging when conditions 1 to 6 hold is the alternative.

Why: after two tickets were finished, the person had to ask whether anything was still wrong; they had nothing in hand to judge it with. The workflow itself is new, and a merge that passes through the person each time is where its mistakes will show.

### Progress lives on the tracker

Test: close the dispatching session, open a fresh one, and it carries on from the tracker alone.

- A label gives the ticket's current state, one at a time: ready, being implemented, in review, waiting for the person.
- A comment records an event. Its first line is a fixed marker that agents and scripts match on; the text for people follows.
- The order of tickets is in each ticket's Blocked by, not in memory or in a conversation.

Where comments go:

| On the merge request | On the ticket |
| --- | --- |
| implementation report, review, fixes, verification: everything about this code | a decision that changed, questions and answers: everything about what to build |

A review finding is a comment on the line it is about, so it can be marked resolved; "every finding has an outcome" is then "no unresolved comment left". Each round also gets one summary comment with the marker.

Checkboxes in the ticket's description are ticked one at a time as each is verified in the way the criterion states. One that needs a person is ticked only after the person has done it. Before merging, the dispatching side reads the description again; an unticked box blocks the merge.

Why: what was done and what came next sat in the dispatching session's conversation and in the agent's memory, with one fixed-format comment on the tracker. A later review had to ask the person for session names and question those sessions to piece the state together. Its findings were posted as one comment on the parent ticket, and the outcome of each finding was then tracked by hand through five more comments. A ticket had all its boxes ticked while one criterion had been checked in a weaker way than it read.

### Six rules for the implementing session

The implementing session reads code, writes code, runs tests and debugs, so it carries the most. It gets only the rules a review cannot repair afterwards. Naming, style and structure belong to the review and to automated checks.

1. Start from the ticket's description and the documents the project file points to. A ticket that cannot be understood that way is reported, not worked around.
2. Cut a branch from the feature branch; every commit subject carries the ticket number.
3. A criterion marked "unit test" or "browser check" has that test in the diff.
4. When the ticket is unclear or two approaches both fit, stop and ask.
5. Run the check command; report only when it passes.
6. Post the report on the merge request in the fixed format, marker on the first line.

The ticket names the model; the person may change it.

Rule 5 has a way out, decided on 2026-12-07 before any run: when the same failure is still there after three attempts, the session reports `not finished`, tells the person and waits, and the person looks into it with that session. "Report only when it passes" had no end when the check could not be made to pass, and nothing said when `not finished` was to be used. The number three is a first guess; correct it from real runs.

Not included: writing tests first, and given/when/then wording or tooling. No failure so far came from their absence. Criteria are already written as behaviour a user can see, each says how it is checked, and rule 3 makes the test exist. Candidate if a review ever cannot match criteria to tests: test titles repeat the criterion's sentence.

Why: commits carried no ticket number. A user-facing flow had no browser check and a review found that two rounds later. Some sessions chose between two readings of a ticket on their own and wrote the choice in the report.

### Every ticket is reviewed once in full, then only its fixes are verified

1. Every ticket, whatever its size, gets one full review before the merge, on two separate axes: does it follow the documented standards, does it do what the ticket says. Two fresh subagents get the diff, the ticket's description and the standards files.
2. Each finding quotes the sentence it breaks. Before posting, the dispatching side checks every finding against the ticket's Decisions and drops what is already decided.
3. The implementing session answers each finding: fixed, not valid with a reason, or needs the person. "Not valid" is a normal outcome.
4. Judgement calls are settled by the implementing session, with its reason written down. They reach the person only when the two sides disagree.
5. After fixes, only the fixes are verified: is each finding dealt with, did the fix break something else. No second full review. Two rounds of fixes at most; what is left goes to the person.
6. Where the project has no written standard, the review does not infer one.

Why: tickets were closed first and reviewed in bulk at the end, twice; the findings became eight fix tickets. The second bulk review covered the first round's small fix tickets and still found a missing console line, a missing browser check and duplicated code, so small tickets are reviewed too. Four findings were posted and then withdrawn because they had been decided earlier; one judgement call was wrong and one finding was overstated. Five judgement calls were put to the person one by one, and each answer was "as you recommend".

### A question for the person stops the work until it is answered

Three things send a question to the person: the implementing session finds the ticket unclear, the implementing session and the review disagree, or two rounds of fixes did not settle it.

- The question is one comment on the ticket, marker on the first line, and the ticket's label changes to waiting for the person. Each question can be read on its own: what is asked with a line or two of background, the options and what each leads to, the asker's recommendation and why.
- The session that asked stops and waits. It does not go ahead on its own recommendation.
- The dispatching side brings the questions to the person one at a time. The person may also answer in the implementing session's window; whoever receives the answer records it.
- The answer is recorded as a comment on the ticket with its marker, saying what was chosen and why, and one of: taken as recommended, taken after discussion, chose otherwise. The description's Decisions is brought up to date. When a flow or a business rule changed, the system map joins the ticket's Docs to update.
- When recording, the other open tickets are checked; one the decision touches has its description changed too.

Revisit "stop and wait" at a range wrap-up once the counts exist. Going ahead on reversible choices and confirming before the merge is the alternative; it fits only if "taken as recommended" with no discussion is the usual answer.

Why: reports listed decisions the implementers had made on their own, and the tickets closed with nobody answering them. The reasons stayed in those sessions' conversations and had to be asked for later. Answers were spread over several comments and the agent's memory. Two tickets ended up with decisions that contradicted each other. The person chose to wait rather than confirm afterwards: their "as you recommend" comes after reading the explanation or talking it through, and is not a sign that the question did not need them.

### Dispatching is its own session and follows a table

The dispatching session is separate from the session that talked the requirements through. It does not design and does not write code: it reads the tracker, works out the next step, opens the window, waits, checks, merges. It can be closed and reopened at any time.

| State on the tracker | Next step |
| --- | --- |
| a ticket is ready, none in progress | open the implementing session |
| report posted, not reviewed | run the check command, start the review |
| findings not answered | hand back to the implementing session |
| every finding answered | verify the fixes |
| conditions 1 to 6 hold | post the brief, wait for the person |
| the person approved | merge, close the ticket, close the window, delete the branch |
| label is waiting for the person | stop and ask, one question at a time |

The agent reads the table and decides. A program that computes the step is written only after the agent gets a step wrong.

A session's name is the project name plus the ticket number, with a counter added when the same ticket is started again. It is written in a comment on the ticket when work starts, so a session is found from its ticket, not by searching names.

Stop and tell the person: the check command fails; the report says not finished; uncommitted changes in the working folder; no report after the waiting limit; a worktree or window left from before; the next ticket is marked for a person; anything the table does not cover.

The scripts that open a window and wait for a report are part of this workflow, not rewritten per project.

Why: the session that discussed the requirements also dispatched every ticket and stayed open for a week; each wake-up carried the whole week. The order of tickets, the model for each and the stop conditions were in the agent's memory. The launch and wait scripts sat in an untracked scratch folder. A later session could not find the session that had done a ticket, because names followed no rule and were written nowhere.

### Which label follows which is written in one place

`reference/tracker-state.md` holds a transitions table: the label a ticket has, the event, who causes it, the label that follows. Skills and the other reference files say "post this marker" or "move the label" and do not name the next label. `docs/table-scenarios.md` lists tracker snapshots with the row the dispatch table must reach from each; it is read against the table whenever the table changes.

Four changes came with it:

1. A posted report with no review leads to the review whatever the label is. The dispatching side still moves the label when the review begins.
2. The merge row matches on `[flow] approved` alone and comes first. The label is not moved after approval.
3. After an answer the label is worked out, not remembered: in review when the report is posted, implementing otherwise.
4. A brief the person does not approve becomes a round of the review carrying their points. That round does not count towards the two rounds of fixes, which exist to end a disagreement between the review and the implementing session.

Why: found on 2026-12-07 by tracing the table by hand, not by a failed run. Who sets which label was spread over six places, and three steps could not be reached by a fresh dispatching session: the review row required a label that only the review's first step set; the merge row required a label the brief had already replaced; and the label to restore after a question was recorded nowhere. A brief that was not approved had no row at all. Each breaks the test "close the dispatching session, open a fresh one, and it carries on from the tracker alone". Confirm or correct these on the first real run.

### After the merge: four things to tidy, and what the session learned is kept

The dispatching side, after closing the ticket:

1. Everything left undone has a ticket. Each item under Not in this ticket, and each "to be handled later" in the report, either has a ticket or is written as "will not be done". A sentence in a comment does not count.
2. Whatever the ticket created in an external system (test records, test accounts) is listed in a comment on the merge request: removed or not, and who removes what is left.
3. Progress about this ticket is deleted from the agent's memory.
4. A handover document states the present situation only. History is in version control and on the tickets.

The implementation report has a fixed section, with its own marker: what the ticket and the documents did not tell me, that I had to look up or ask. The window closes at the merge, so this is the only moment that session's knowledge can be kept.

Standards and rules are not changed per ticket. The entries are dealt with at the range wrap-up, with the person. One exception: at each merge the dispatching side collects the entries of this feature's merged tickets by their marker; when the same thing appears in a second ticket, it is raised with the person then.

Why per range and not per ticket: an approach changed three times within one feature, and only the end showed which version was the rule. An agent memory that was added to after every step reached 33 entries with nothing removed. A rule changes what every later session does, so the person approves it, and one sitting over many tickets is easier to judge than a prompt after each. The cost is that later tickets of the same feature do not benefit; the exception covers what repeats.

Why: a part left out of a ticket stayed as one sentence in a comment. Test records made in an external system were only listed after the person asked. A later review had to question closed sessions for what they knew.

## Stage 4: wrapping up the range

In order:

1. Reconcile: every child ticket listed on the parent is closed, or says where it moved.
2. Open the merge request from the feature branch to the main branch and review the whole feature once, by the same rules as a ticket's review. The spec axis is checked against the spec and the system map, not against single tickets.
3. Findings become tickets and go through stage 3.
4. The person does the tickets marked for a person: manual testing, deployment.
5. Merge to the main branch, by the dispatching side once the person agrees.
6. Retro, with the person, run with the existing `retro` skill. This workflow supplies its input as one list, all collected by marker: the "what I was not told" entries, the counts of how decisions were answered, the number of fix rounds per ticket. The retro is finished when no entry on the list lacks a written outcome.
7. Apply the outcomes; cut the agent's memory for this feature down to a few lines.

Limit of the retro's input: a session does not write down what it never noticed. Those are found by the review and by the person's testing.

Why: every ticket was closed while deployment, manual testing, the parent ticket and the merge to the main branch were still open, and the retro happened only because the person asked. Two terms for the same thing were each fine inside their own ticket; only together did they disagree, and one ticket then changed eleven places. The retro was pieced together from conversation logs by two sessions and still left out a step the person had to point out.

### Worktrees only for tickets running at the same time

1. Worktrees are for agents. The person stays in the main folder: reading code, running the dev server and manual testing all happen there, on the feature branch after the merge.
2. Whoever opens a worktree removes it, right after its merge request merges.
3. Before dispatching, list the existing worktrees and deal with any left over.

Why: worktrees were left open and kept their branches locked, so the main folder could not switch to them. The person edited files in one folder while the server ran from another.

## Changes after the blank-child-tickets retro (2026-12-11)

Settled with the person at the wrap-up of jira-board #52. Each line: the change, then the failure behind it.

1. The person's `ready-for-human` tickets are done at the wrap-up's step 4, after the whole-feature review's fixes merge; the dispatch table sends the feature to `wrap-up` when only those tickets are open. Why: acceptance on the RD host was done before the whole-feature review, a finding then changed the accepted path, and the feature needed a second deployment and a second acceptance.
2. An implementing session stages its files by name. Why: `git add -A` committed a TypeScript build cache.
3. The review renders every Mermaid diagram a diff changed. Why: one semicolon broke a diagram and nothing but a hand-run render showed it. A check in the check command was weighed and dropped: one occurrence did not justify a new dependency.
4. Recording an answer also rewrites the spec ticket. Why: the spec fell five decisions behind its child tickets, and the next feature's interview was told to read it.
5. The standards axis compares a diff with names and patterns already on the feature branch. Why: two tickets wrote one flow's state in two ways; each passed its own review, and unifying them cost a ticket after acceptance.
6. A ticket points to a place by file and quoted text; a line number never stands alone. On trial: check at the next wrap-up whether sessions still report places they could not find.
7. A documents-only diff of 30 lines or fewer is reviewed by the dispatching side without subagents. Why: three merge requests were already reviewed that way against the written rule.
8. The count of the dispatching side's stops is no longer gathered for the retro. Why: no marker recorded them, no decision used the count, and the person is present at every stop.
9. Questions come in two classes. A session asks and stops for what changes a user-visible behaviour or business rule, an external write, the ticket's scope, or a ticket that contradicts itself. It decides names, places on the screen and implementation details itself, lists them in the report, and the brief shows them. Why: of 21 decisions 14 were as recommended, 3 after discussion, 2 chosen otherwise; one question waited thirteen hours for an as-recommended answer; and three behaviour decisions reached the person only in a brief because the old rule drew no line.
10. Every brief is still approved. Why: 11 of 11 were approved first time, yet briefs surfaced one behaviour decision and one follow-up ticket, and the two-class rule relies on the person reading each one.

Dropped: a check for Chinese domain terms in English prose (review caught all three cases cheaply); requiring tickets to name every new label and field in both languages (five names chosen by sessions were all accepted).

## Changes after the fill-in-child-tickets retro (2026-12-15)

Settled with the person at the wrap-up of jira-board #62. Each line: the change, then the failure behind it.

1. The review searches the whole repo for sentences the diff made wrong, and the ticket's writer does the same search before filling in Docs to update. The fix prefers one stating place and pointers to it. Why: one server rule was written in seven places (README, decision record, system map, glossary, three code comments); the per-ticket reviews, which read only the diff, missed six stale sentences, and the two reviews told to look for them found them all. The search lowers the number missed; it cannot guarantee none.
2. The dispatching side ticks the acceptance boxes, from the report's Criteria and the review. Why: a box ticked by the session that wrote the code only repeated that session's own claim, so merge condition 6 checked nothing.
3. The person may ask the implementing session directly for a change; that session rewrites the description, posts the `[flow] answer`, and lists the commits in a `[flow] note`. Why: the person did so on two merge requests, and nothing said how the dispatching side would learn of it.
4. Rule 6 of 2026-12-11 (point by file and quoted text) is no longer on trial. Why: across six merge requests no session reported a place it could not find.

Left to the project file (jira-board): the quick check per commit and the full check before the report; a sample of text written to an external system shown to the person before tickets; both languages on a ticket that adds screen text; a line saying the project file is outside git. The last-but-one reverses a point dropped on 2026-12-11: this time a session translated a whole form's labels with nothing to check them against.

Not done: a CI job for the check command (the person: not now).

## Changes after the parent-ticket-form-fixes retro (2026-12-15)

Settled with the person at the wrap-up of jira-board #74. Each line: the change, then the failure behind it.

1. A finding that asks for one value or API in place of another says the two are equivalent and how that was checked; when it cannot be checked it is a question. Why: a review called `c="var(--mantine-color-error)"` an inconsistent spelling, the fix made it `c="red"`, and the two are different reds in dark mode. The whole-feature review caught it; undoing it took a ticket.
2. A message asking for an answer under a marker gives the marker's first line exactly. Why: a session answered round 1 under `[flow] fixes 3`, the waiting script matched nothing, and the person had to say the session was done.
3. A change to a diagram is given on the ticket as the whole changed stretch of lines in order, and the person is shown that stretch. Why: "add a step before this line" was carried out to the letter and put the step after two notes the code runs later; the person had agreed to the wording without seeing the order.
4. Questions stay in two classes (rule 9 of 2026-12-11). Why: 4 questions, all answered as recommended, none waited long, and one was a behaviour decision the person wanted to confirm.
5. Every brief is still approved. Why: 6 of 6 approved first time, and three of them carried something the person had to know: a behaviour, the scope of a new styling rule, and a diagram order changed by the review.

Left to the project file (jira-board): the translations check also fails on Chinese in comments; a written standard for the browser checks (`web/docs/browser-checks.md`, jira-board #83), after absence assertions before render (twice), four parallel sets of helpers and a throwing wait were each left to the review's judgement.

Not done: caching library behaviour found by reading its source (react-hook-form, Mantine); a rule for tickets that tidy code (the extra round was the review working); CI and a pre-commit hook (the person, earlier the same day: not now).

## Changes after the 2026-12-15 discussion

Settled with the person on 2026-12-15, after three features and two single tickets on jira-board (25 tickets). The numbers behind them are in `baseline-2026-12-15.md`; the next feature is a trial run compared against that page. Each line: the change, then the failure or the reason behind it.

1. A request that changes what a user sees gets a throwaway HTML draft of every changed screen, agreed with the person before tickets are written. In the project file template. Why: in #62 three briefs were returned five times in all; four of the five points were a form's default, help text or field placement, which the tickets had stated the way the review then confirmed.
2. The implementer is a subagent of the dispatching session. The window, its three scripts and the session names are removed. Why: with two windows the person repeatedly did not know which one they were talking to; and keeping the window as a second way left the rules 11 per cent longer than before these changes. A subagent cannot ask the person, so it ends its turn on a question and whoever continues knows only the ticket and the merge request.
3. `[flow] started` is gone; the branch and the model are in `[flow] ready-check`. Why: its use was to find the window.
4. `[flow] note` is gone. The person asks the dispatching session for a change, or leaves a comment; it becomes a round that carries the person's points. Why: the note existed for a person talking to the implementing window, and across the features that followed it was never posted.
5. `[flow] answer` only answers a `[flow] question`, one comment per question. A description rewritten for any other reason gets `[flow] changed`, whose second line says where the change came from. Why: in #62 one real question was asked, yet four answers carried an outcome tag and about nine more had none; the retro's count of answers meant nothing, and an unrelated answer could close an open question.
6. A `(person)` criterion no longer holds back the brief. The brief lists each with the steps to check it, and approving the brief ticks them. Why: the rule said an unticked box blocks the brief, and every run posted the brief first and ticked at approval.
7. The review's spec axis finds and reads the check behind every acceptance criterion. Why: "the review verified it" decided whether a box was ticked, and nothing said what the review had to do.
8. The whole-repo search has an owner at each step: the ticket's writer (now also in the project file template, the only file read while tickets are written), the implementer, who reports the words searched for, and the review's spec axis, which searches again. The ready check looks for the words. Why: the rule of 2026-12-15 named nobody, and the ticket's writer never saw it.
9. `flow:implementing` and `flow:in-review` are one label, `flow:in-progress`. Why: the dispatching side works from markers; the two labels told the person nothing they act on.
10. A ticket with no parent is cut from the main branch and merged into it; it has no whole-feature review and no wrap-up, and its not-told lines are gathered at the next retro. Why: two such tickets ran by the dispatching side's own judgement.
11. The project file may name a release branch. One merge request from the main branch to it stays open, opened and kept up to date by the dispatching side, merged by the person with a merge commit. Why: a single ticket lands on the main branch with nothing between it and what is deployed.
12. After each merge the dispatching side writes its own `### [flow] not told` into `[flow] created` and tells the person it is a safe point to `/clear`. Clearing is the person's choice. Why: the dispatching sessions ran 265 to 425 turns and took 41 to 65 per cent of a feature's cache reads; and what a dispatching session had to decide for itself was recorded nowhere.
13. The wrap-up's question about defaults names the two-class line instead of "stopping for every question", which the change of 2026-12-11 had already ended; it also asks which step cost more than it was worth.

Kept: every brief is approved, whatever the ticket changes. Letting tickets that change no screen merge unread was weighed and dropped: 22 of 25 briefs were approved first time, but nothing would stand in for the person's reading, since the project has no test-first habit and no CI. To be weighed again when it has both.

Not done: a role file giving each task a persona (the skills already are the working rules for each role; an agent definition file with restricted tools waits for a failure that needs it); a program that computes the next step in place of the dispatch table (no failure yet at this size); CI (the person, 2026-12-15: not now).

## Changes during the trial run on jira-board #84

Settled with the person on 2026-12-17.

1. The merge removes the ticket's `flow:` label: a row in the Transitions table, and step 2 of the dispatch skill's Merge. Why: the table had no row for the merge, so #85 and #86 were closed still carrying `flow:waiting-for-person`; the dispatching side removed it by its own judgement both times and wrote it under not told both times. The dispatch table's rows for that label do not say "open ticket", so a closed ticket carrying it could be read as a brief still waiting.
2. Two features at once. One feature at a time has tickets being dispatched. Design (flow one) is not limited: the next feature's interview, spec and tickets go ahead while the current one is in the loop, and its ready tickets wait. The next feature starts being dispatched once every agent ticket of the current one is merged into its feature branch; it does not wait for the wrap-up. During that overlap the next feature branch is cut from the current feature branch, not from the main branch. Two features may be dispatched at the same time only when the places they change do not overlap: each lists, when its tickets are written, the shared places it changes (a registry, the locale files, a sentence in a document that names every member of a set), the two lists have nothing in common, and the checks a person does on a shared test host are queued. Not yet written into the dispatch skill, the wrap-up skill or the project file template. Why: jira-board #93 was designed while #84 was in the loop, which cost nothing, and was then set to run beside it from the main branch. Before one ticket of #93 started, that had already produced: the same lines changed by both (the form registry, both locale files, one sentence in three documents); a ticket told to rebuild something that existed only on the other feature branch; a tidy-up ticket whose scope depended on which feature merged first, so a further ticket was cut to go round it; two checks by the person needing the one test host with different branches deployed; and the main folder, where the person stays, able to hold only one of the two branches. The baseline measured a feature at one to two days in the loop and a median of about twenty minutes from report to approval, so running two side by side saves a day or two at most. Running the two as one pool of tickets straight onto the main branch, with no feature branch, was weighed and not taken: the whole-feature review, the person's check on the test host and the release merge request all hang on the feature branch reaching the main branch once.

## Changes from the retro of jira-board #84

Settled with the person on 2026-12-17, one entry at a time, from the 24 retro candidates gathered at the wrap-up of jira-board #84 (VSaaS child ticket forms). The outcome of every entry is on #84. Each line: the change, then the failure behind it.

1. A sixth ready condition: every file, test, check and locale key the description names is opened on the base branch's tip and is what the description says, and the description's points are read against each other; `[flow] ready-check` lists the names looked up. Why: three tickets the dispatching side wrote after the whole-feature review had faults the five conditions do not look for: #101 contradicted itself, #103 named tests that do not exist and a check whose message says more than it checks. The dispatching side read #102 and #103 this way by its own judgement and caught #103's faults before it started.
2. A ticket writes a stop condition as an event that can be seen, and the implementer takes a stop condition it cannot judge as met. Why: #102 said to stop if a test "saw a different list of fields"; unifying a helper changed the shape of the expected objects, and the implementer judged that not to count and went on.
3. `[flow] changed` gains a fourth origin, `the ticket was wrong`, one origin per comment, and the wrap-up counts it. Why: two of #103's three rewrites were the dispatching side's own corrections and had no origin to name; they were filed under another ticket's answer, so the retro could not count them.
4. Every fact in a question's background is read in the file by whoever asks, and quoted. Why: a review subagent's line, never checked, was put to the person as the premise of a question ("the VSaaSVendor form has hints in two places"); it was false, and the person decided on it.
5. What the whole-feature review needs the person to decide is a `[flow] question` and `[flow] answer` on the spec ticket. Why: the question sat in the review's summary, and its answer was posted on a ticket written afterwards, with no question to answer.
6. The dispatching side posts a question the review raises itself, and hands on the round's findings that do not depend on it. Why: done that way twice by its own judgement, each saving an implementer turn.
7. The review's own-reading exception covers code comments. Why: a four-line diff with one comment line left the dispatching side unsure.
8. The dispatching side creates the feature branch when it does not exist. Why: done by its own judgement on #85.
9. Removed: the dispatch skill's list of stop events (each is said where it happens), the implement skill's rules that repeated its steps, the tidy step about handover documents, which named none. The project file template now says a ticket says only what is particular to it. Why: the person, during this retro: rules that change nothing make an agent confused or not follow; and the 「怎麼做」 section copied into every ticket had begun to differ from the project file it copied.

Not done, each with its reason on #84: a rule for a declined judgement call that leaves duplication (the brief shows it); a sentence on who moves a label after the report (the Transitions table says it; seen once); a pre-commit hook (the entry's premise was false: the per-commit command already lints the browser checks); writing every library behaviour found by trying.

The three wrap-up questions: the line between asking and deciding is not moved; every brief is still approved; the four tidy-up tickets from the whole-feature review were named as the step that cost most, and the person chose to look again next time.

A copy of a project's project file, made before the workflow changes it, goes in `docs/project-files/<project>/`, which `.git/info/exclude` keeps out of git: the project file is outside the project's git, and this repo is public while a project file holds that project's internal rules.

## Changes from the retro of jira-board #93

Settled with the person on 2026-12-21, from the 89 retro candidates gathered at the wrap-up of jira-board #93 (AM, AMDeleteAccount, Payment and Release child ticket forms) and the six tickets with no parent closed since #84's retro. The outcome of every entry is on #93. Each line: the change, then the failure behind it.

1. The agreed screen draft is kept until the feature merges, attached to the spec ticket, and a decision that changes the screen changes the draft first, confirmed by the person before the work goes on (project file template, The screen). Why: #93's drafts were deleted once agreed and the tickets carried the words only; #96's implementer drew a sub-heading at a field label's size, and the person turned the brief down. A local mode with fake data was considered and not built: the person had seen the screen, as a draft; what was missing was the draft.
2. The dispatching side merges the main branch into the feature branch before every ticket starts, when the main branch has moved (dispatch skill, Start). Why: during #93 a colleague hid Release on the parent form in the main branch while #97 built the Release form; #97's ready check saw the main branch eight commits ahead, had no rule, and left it for the wrap-up, where it cost a question to the person and a rewritten acceptance ticket. A merge, never a rebase: comments on the tracker name commits, and a rebase would need a force push each time.
3. A finished implementer is continued by its agent id (dispatch skill, The implementer). Why: the skill said to continue it while `ListAgents` lists it; a finished subagent is never listed, so three tickets recorded three different experiences, two of them starting a new implementer that had to read everything again.
4. The review checks its findings against the spec ticket's decisions too (review.md, rule 9). Why: #97's review asked for a component test because a sibling form had one; #93's testing decisions said this batch adds none, and the ticket's own Decisions only pointed at #93. Two reviews ruled in opposite directions and the person had to settle it at the wrap-up.
5. Tickets stop carrying a closing section that repeats the project file (how to branch, the commit format, the per-commit check). Why: the person, at this retro's pass for rules that change nothing: every line of it is in the project file, which the implementer reads itself, and the copy on a ticket goes stale when the project file changes.

In jira-board itself, not in this workflow: a pre-commit hook for the per-commit check (two implementers skipped or hid it, #108 and #106; #84's retro had dropped a hook on a different premise), a line on what to do when `glab mr note resolve` fails, and a check of the diagram page in headless Chrome before the person sees it (the page shown at #93's wrap-up drew nothing, by the dispatching side's own slip).

Not done, each with its reason on #93: a rule for a check that fails once and then passes (seen once); a rule for another session moving the shared working folder (seen once); adding the opening-value limit of `renderToStaticMarkup` to the testing document (seen once).

The three wrap-up questions: the line between asking and deciding is not moved; every brief is still approved, behaviour-unchanged tickets included; no step was named as costing more than it was worth. The dispatching side's own candidate, a two-subagent review of a fifteen-line rename that found nothing, was put to the person, who left it.

## Changes from the retro of jira-board #104

Settled with the person on 2026-12-22 and 2026-12-23, from the 33 retro candidates gathered at the wrap-up of jira-board #104 (the Infra child ticket form) and the one ticket with no parent closed since #93's retro. The outcome of every entry is on #104. Each line: the change, then the failure behind it.

1. Ready condition 5 also asks that a criterion's kind of check can see what the criterion asks (`reference/ticket.md`). Why: criteria marked `(unit test)` asked for clicks and a drop-down's options twice (#111, #112), where the unit tests have no DOM; the condition only read that a kind was named. The first was found by the implementer halfway through and cost a question to the person, three rewritten descriptions and a round on !72.
2. After a merge, a decision that changes what a user sees or a business rule is written back to the spec ticket (dispatch skill, tidy step 2). Why: `question.md` writes back after a `[flow] answer` only; a decision made while slicing (#110) and one in an approved Decided myself line (!73) stayed on a closed ticket and a closed merge request, and the whole-feature review found the spec behind in three places. A person on a team would remember them; a fresh dispatching session reads the spec ticket and nothing else. Narrowed to those two kinds, with no marker of its own: most merges have nothing to write.

In jira-board itself, not in this workflow: the project file tells whoever writes a ticket to pick the kind of check that can see the criterion; and one ticket (#118) adds to its documents the opening value a unit test cannot read (second time), resolving the implementer's marker comments, how to attach a file to a ticket, and looking a field up inside its section in a browser check (second time).

Not done, each with its reason on #104: library and tool behaviours seen once; what to record when the person withdraws a point, amending a fix into an earlier commit, and an acceptance done by other steps than the ticket's (each once, each settled by the person on the spot); a withdrawn finding of the whole-feature review (once).

The pass for rules to remove found nothing: its one candidate, the project file's line on adding a child ticket form, stays because three forms are still to come.

The three wrap-up questions: the line between asking and deciding is not moved (one question in the feature, answered as recommended, no Decided myself line turned down); every brief is still approved, behaviour-unchanged tickets included; no step was named as costing more than it was worth. Recorded only: the whole-feature review led to one tidy-up ticket (#119), against four at #84.
