# The system map

One file in the repo that shows the person, and any new session, the whole system at its current state.

| Part | Form |
| --- | --- |
| The parts of the system: the browser, the server, each external system, and what each is responsible for | one component diagram |
| Each main feature's flow: who calls whom, what is passed, where a decision is made | one sequence diagram per feature |
| The business rules | one line each, with a link to the decision record where one exists |

Diagrams are Mermaid text, so they are versioned with the code and drawn by the tracker.

The map states what is true now. When a ticket changes a flow, the map is under that ticket's Docs to update and changes in the same merge request; the review's spec axis checks it. A map that has fallen behind is worse than none.

Draw from the code, and name every place the code and the written decisions disagree instead of choosing one.
