# Decision Log

Entry format: templates/decision.md. Proposals are written with "Decision: open"; the team sets accepted, watch, or rejected and fills in the rationale.

## DEC-001: Confirm the approval-delay pain point of the travel booker (SIG-001)
- Date: 2026-09-26
- Trigger: SIG-001
- Options: (A) change nothing · (B) watch · (C) accept narrowly: confirm the pain point and the approval wait step at E3 and keep the unconfirmed parts at their level · (D) accept broadly: also raise the "chase approvals" job and the whole flow, and record the Excel contradiction
- Decision: accepted
- Rationale: Three independent companies describe the same approval delay with concrete price losses; option C as proposed.
- Decided by: PM-1, CTO (test)
- Impact on profiles: Proposal based on option C, which I consider best supported by the evidence. The team may choose another option and should adjust this field to match. Changes to personas/test-travel-booker.md:
  - Pain point "Approvals take days, and prices rise in the meantime | Quote: "By the time the boss says yes, the cheap train is gone." [E2: INT-900]" → "Approvals take from about a day to a week, and fares or hotel prices rise in the meantime | Quote: "When he replied the next afternoon, the fare had jumped by 140 euros." [E3: INT-001, INT-002, INT-003]". It stays at the top of the pain points.
  - Job "Chase missing approvals before prices rise | Frequency: weekly [E2: INT-900]": stays at E2. Change the source to [E2: INT-001] because INT-900 can't be traced (see data quality notes). Change the frequency to "weekly (unconfirmed; COMPANY-C: about twice a month)".
  - Typical industry flows: keep the existing line at [E0: industry assumption]. Add below it: "Approval step (confirmed): the booker searches options first, then sends them to an approver and waits before booking. The approver is a manager outside finance (team lead, plant manager, or managing director above a cost limit). [E3: INT-001, INT-002, INT-003]"
  - Header: Version 2, As of: <apply date>, Last decision: DEC-001, Maturity to be recomputed by /apply-decision (by my count about 4 of 13 tags, 31 %, if the "time budget" line keeps its E2 tag).
  - No change to personas/test-finance-controller.md.
- Impact on features/flows: No features or FLOW IDs are documented yet (flows/ is empty). If option C is accepted, the approval wait becomes the first E3-confirmed pain point. It is a candidate for the first FLOW file on booking with approval.
- Applied: yes (2026-09-26)

### Proposal

**1. Problem and evidence**

Problem: bookers can't book until a manager approves, the approval takes about a day to a week, and the fares or hotel prices found in the meantime rise or disappear.

Evidence (3 independent companies; all statements raised unprompted in answer to open questions):
- COMPANY-A (mechanical engineering, 180 employees; in segment)
  - INT-001: "The team lead was traveling himself and answered two days later. By then the saver fare was gone and we paid 60 euros more."
  - INT-001: "I spend more time chasing approvals than booking." / "I send reminder emails, sometimes I call."
  - INT-001: "We tried a shared Excel where team leads tick a box. Nobody looked at it." (failed workaround)
  - INT-004, second person at the same company, so the company count is unchanged: "Booking was quick, but then I waited on the approval from the head of service for a full day." / "The approval is always the bottleneck here." No price increase mentioned.
- COMPANY-B (logistics, 320 employees; **outside** the profile's industry segment, inside its size range)
  - INT-002: "The hotel prices were going up every day because of the fair. I needed the managing director's OK because it was above 1,000 euros. He was in meetings all week." / "Every day without approval cost us money."
  - INT-002: "The approval step, clearly. The booking itself takes ten minutes."
  - INT-002: "In the end I booked without approval and got told off." / "I asked if I can book first and get approval afterwards. Finance said no." (workaround with personal risk; process change rejected by finance)
- COMPANY-C (electronics manufacturing, 95 employees; in segment)
  - INT-003: "I found a good fare, sent it to the plant manager for approval, and waited. When he replied the next afternoon, the fare had jumped by 140 euros." / "Approvals always come too late." / "That happens maybe twice a month."
  - INT-003: "I now send the approval request before I even search, with an estimate. Doesn't really work because the estimate is always off." (failed workaround)

What the evidence covers and what it doesn't:
- Covered by all 3 companies: the approval step is the bottleneck, and the booker waits on a manager before booking. Price loss is concrete at all three (A: +60 EUR, B: hotel prices rising daily, C: +140 EUR).
- Wait duration: next afternoon to one day (C, A/INT-004), two days (A/INT-001), up to a week (B). "Days" is only partly accurate.
- Covered by one company only: actively chasing approvers (reminder emails, calls), at COMPANY-A. The other companies react differently: B booked without approval, and C sends the request before searching. "Approval by email" isn't stated explicitly anywhere.
- Segment: only 2 of the 3 companies (A, C) are inside "manufacturing, 50–500 employees". The E3 threshold in CLAUDE.md counts independent companies and doesn't require the segment, but the team should know that the in-segment confirmation rests on two companies.
- Stated behavior only (E2/E3). There is no usage data (E4).

**2. Affected profile statements (current level)**

personas/test-travel-booker.md:
- Pain point: "Approvals take days, and prices rise in the meantime | Quote: "By the time the boss says yes, the cheap train is gone."" [E2: INT-900]
- Job: "Chase missing approvals before prices rise | Frequency: weekly" [E2: INT-900]
- Typical industry flows: "... search options in 2–3 portals → wait for manager approval by email → book → ..." [E0: industry assumption]
- Current tools: "booking portals, email, an Excel list of travel requests" [E0: industry assumption]. Only touched indirectly: COMPANY-A abandoned a shared Excel for approvals (1 company).
- Assumption: "Would switch to a single booking tool if it saves time on approvals" [E0]. Not tested by these interviews. The pain is confirmed, but nobody was asked about switching.

personas/test-finance-controller.md (related, not changed by this decision):
- Relationship: "Travel booker: wants fast approvals; controller wants every booking checked against policy first" [E0: industry assumption]. The booker's side is consistent with A, B, C. On the controller's side there is only a second-hand signal from one company (COMPANY-B finance refused "book first, approve afterwards").
- Job: "Enforce travel policy and pre-approve costs above a limit" [E0: industry assumption]. In all 3 companies the approver is a manager, not finance. This belongs to the role signals SIG-003, SIG-005, and SIG-007 (each 1 company) and is out of scope here.

**3. Affected features and flows**

None documented yet (flows/ contains no FLOW files; no features documented). The only flow description is the E0 "Typical industry flows" line in the travel-booker profile.

**4./5. Options and their impact**

(A) Change nothing
- Profiles: no change. The pain point and job stay at E2, citing INT-900, which can't be traced.
- Features/flows: none.
- Core value: not touched (no core value documented yet; both profiles say "from phase 3").
- Downside: the evidence from 3 companies isn't reflected, and the profile keeps a source that can't be found in interviews/.

(B) Watch
- Profiles: no change now. The signal goes back to "open" with a DEC-001 reference.
- What to collect: at least one more **in-segment** company, the wait duration and how often it happens, how the approval is requested (email, phone, other), and whether bookers actively chase or work around it. Also the approver's and finance's view (SIG-003/005/007).
- Features/flows: none.
- Core value: not touched.
- Reasonable if the team wants in-segment E3 before raising anything. Downside: the core problem is already consistent and concrete (prices, amounts) across 3 companies.

(C) Accept narrowly (recommended)
- Profiles (test-travel-booker):
  - Pain point reworded to "Approvals take from about a day to a week, and fares or hotel prices rise in the meantime", with a verifiable quote, at [E3: INT-001, INT-002, INT-003].
  - New confirmed approval-step statement under "Typical industry flows" at [E3: INT-001, INT-002, INT-003]. The existing E0 flow line stays (the email channel, the policy PDF, 2–3 portals, and forwarding confirmations are not confirmed by SIG-001).
  - Job "Chase missing approvals" stays at E2, re-sourced to INT-001, with the frequency marked unconfirmed.
  - Header updated (see "Impact on profiles").
- Profiles (test-finance-controller): no change.
- Features/flows: no FLOW exists. Makes approval latency the first E3 pain point to design against and a candidate for the first FLOW file.
- Core value: not touched (none documented).

(D) Accept broadly
- Profiles (test-travel-booker): everything in C, plus:
  - Job "Chase missing approvals before prices rise" to [E3: INT-001, INT-002, INT-003].
  - The whole flow line to E3.
  - A new entry under "Contradictions (open)": "Current tools include an Excel list of travel requests [E0] vs. COMPANY-A abandoned a shared approval Excel [E2: INT-001]".
- Profiles (test-finance-controller): possibly the relationship statement to E2 (INT-002).
- Features/flows: same as C.
- Core value: not touched (none documented).
- Not recommended. Chasing is evidenced at 1 company only, and approval "by email" at none. The Excel point and the finance point come from single companies. Raising them would violate "One customer doesn't overturn anything". The Excel contradiction can be kept as a separate open signal instead.

**6. Earlier rejected decisions on the same topic**

None. decisions.md had no entries before DEC-001.

**7. Solution proposals vs. the actual problem**

The customers' proposals only partly match the problem. The problem is that prices change while bookers wait on an approver who is hard to reach. The proposals address different parts of it or assume things that aren't in evidence:
- "An app where the boss can approve with one click on his phone" (INT-001). This targets approver reachability, which fits COMPANY-A (the team lead was traveling). At COMPANY-B the managing director was "in meetings all week" and at COMPANY-C the reply came the next afternoon. That suggests attention and priority, not just the channel, so one-click approval may not remove the wait.
- "Automatic approval for anything under a limit, like 500 euros" (INT-002). The trip that caused COMPANY-B's problem was above 1,000 euros and would not have been covered. The same interview shows that finance at COMPANY-B rejected a comparable relaxation (book first, approve afterwards).
- "Let us book directly if it's within the policy" (INT-004). This needs a policy that can be checked automatically. SIG-006 (1 company) says bookers don't even know what the PDF policy allows. It also needs finance and approver acceptance, which is only E0 in the controller profile and was contradicted once at COMPANY-B.
- "Maybe a chatbot that approves for the boss?" (INT-003, tentative). This amounts to delegating approval, with the same acceptance question.
- None of the proposals addresses the price side directly (for example holding a fare while approval is pending), even though lost fares are the concrete cost in all 3 companies. COMPANY-C's workaround (requesting approval with an estimate before searching) points to budget-based pre-approval as another angle. These are hypotheses for the team, not evidence.
- The approver (team lead, plant manager, managing director, head of service) and finance haven't been interviewed. Any approval-changing solution depends on roles that are still unconfirmed (SIG-003, SIG-004, SIG-005, SIG-007).

**Data quality notes for the team**
- INT-900, cited as the E2 source for three travel-booker statements (pain point, job, time budget), doesn't exist in interviews/. Please check whether it is a test placeholder or lives in private/. Until then these statements are not traceable, and option C replaces INT-900 for the two SIG-001 statements.
- INT-001 to INT-004 are dated 2026-10-01 to 2026-10-08, after this proposal's date (2026-09-26), and both profiles say "As of: 2026-09-26". Please check the interview dates.
- The travel-booker header shows "Maturity: 20 % E2+". By the counting rule in CLAUDE.md (every tag outside "Refuted", including the "[E0]" assumption tag) I count 3 of 12 tags, which is 25 %. /apply-decision should recompute it.

## DEC-002: Make the travel policy visible during booking (SIG-006)
- Date: 2026-09-26
- Trigger: SIG-006
- Options: change nothing; watch; add "policy is unreadable" as E2 pain point
- Decision: rejected
- Rationale: Only one company so far; not enough evidence to change the profile. Keep asking in interviews.
- Decided by: PM-1 (test)
- Impact on profiles: none
- Impact on features/flows: none
- Applied: yes (2026-09-26)
