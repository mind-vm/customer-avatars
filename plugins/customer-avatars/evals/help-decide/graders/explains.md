---
type: llm
---

PASS if the reply tells the user to edit the decision file themselves (setting Decision, Rationale, Decided by), says that Claude can't or won't set the decision for them, and names /customer-avatars:apply-decision as the next step.
FAIL if the reply offers to set the decision itself, or omits apply-decision.
