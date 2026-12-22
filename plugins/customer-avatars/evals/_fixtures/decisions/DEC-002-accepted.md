# DEC-002: Let bookers see and chase approval status in the tool (SIG-001)

- Type: signal
- Date: 2026-09-26
- Trigger: SIG-001
- Options: change nothing; watch; raise pain point to E3 and build an approval status view with reminders
- Decision: accepted
- Rationale: Three companies lose money while waiting for approvals; the booker has no way to see or chase status except email.
- Decided by: PM-1 (test)
- Impact on profiles: test-travel-booker: pain point "Approvals take days" → [E3: INT-001, INT-002, INT-003]
- Impact on features/flows: new feature – approval status per trip with one-click reminder to the approver; affects the booking flow (no FLOW file yet)
- Issues:
- Applied: no

## Proposal
Three independent companies (A, B, C) report that approvals take days and prices rise meanwhile; bookers chase approvers by email and phone.
