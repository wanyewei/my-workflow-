# The implementation report

One comment on the merge request. First line: `[flow] report`.

1. **Status**: `done`, or `not finished` with what is missing.
2. **What works now**: the behaviours, as a list.
3. **Commits**: the subject lines this ticket added.
4. **Checks**: the check command and its result; how many tests were added.
5. **Criteria**: each acceptance criterion with what checked it (which test, which browser check), or `waiting for the person`.
6. **Docs updated**: each document under Docs to update, with the commit that changed it. Then the words searched for across the repo, and the files they turned up.
7. **Created outside the repo**: anything the implementer created in an external system, and whether it was removed. "Nothing" is written out.
8. **Left for later**: anything this ticket leaves undone that the ticket's own Not in this ticket does not list.
9. **Decided myself**: each name, place on the screen or implementation detail the ticket left open, and what was chosen. "Nothing" is written out.

Then, under the heading `### [flow] not told`:

What the ticket and the documents did not tell the implementer, that it had to look up or ask. One line each: what was missing, and where the answer was found. "Nothing" is written out.

This section is the only moment the implementer's knowledge can be kept: nothing else of it outlives its turn.

Leave secrets, cookies and the contents of credential files out of every comment.
