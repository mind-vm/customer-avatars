# Signal Log

Threshold for decision readiness: 3 independent companies (see CLAUDE.md)

Entry format: templates/signal.md. Count companies, not people. Avatar statements never count.

## SIG-001: Waiting for travel approval delays bookings, so cheaper fares expire and the booker spends time chasing approvers
- Type: problem
- Affected role(s): test-travel-booker (also involves the approving team lead)
- Status: decided
- Independent companies: 3 (COMPANY-A, COMPANY-B, COMPANY-C)
- Contradicts profile: no → confirms test-travel-booker pain point "Approvals take days, and prices rise in the meantime" [E2: INT-900] and job "Chase missing approvals before prices rise" [E2: INT-900]; confirms flow step "wait for manager approval by email" [E0: industry assumption]. Partially contradicts "Current tools: ... an Excel list of travel requests" [E0: industry assumption]: COMPANY-A tried a shared Excel for approvals and abandoned it. COMPANY-B (INT-002) is in logistics, outside the profile segment "manufacturing, 50–500 employees" (320 employees fits the size range). COMPANY-C (INT-003, electronics manufacturing, 95 employees) is inside the profile segment and confirms the same pain point [E2: INT-900]; at COMPANY-C the approver is the plant manager (see SIG-007). INT-004 (second person at COMPANY-A) confirms the approval bottleneck and describes the booking step itself as quick. This fits the pain point [E2: INT-900], but the wait there was "a full day" rather than days, and no price increase was mentioned.
- Evidence:
  - [INT-001, COMPANY-A]: "The team lead was traveling himself and answered two days later. By then the saver fare was gone and we paid 60 euros more." | raised unprompted: yes
  - [INT-001, COMPANY-A]: "I spend more time chasing approvals than booking." / "I send reminder emails, sometimes I call." | raised unprompted: yes
  - [INT-001, COMPANY-A]: "We tried a shared Excel where team leads tick a box. Nobody looked at it." (failed workaround) | raised unprompted: yes
  - [INT-002, COMPANY-B]: "The hotel prices were going up every day because of the fair. I needed the managing director's OK because it was above 1,000 euros. He was in meetings all week." / "Every day without approval cost us money." | raised unprompted: yes (question was the open "Tell me about the last time you booked a trip.")
  - [INT-002, COMPANY-B]: "The approval step, clearly. The booking itself takes ten minutes." | raised unprompted: yes (question was the open "What was the hardest part?")
  - [INT-002, COMPANY-B]: "In the end I booked without approval and got told off." / "I asked if I can book first and get approval afterwards. Finance said no." (workaround with personal risk; rejected process change) | raised unprompted: yes (first part unprompted; second part answered the generic follow-up "What have you tried?")
  - [INT-003, COMPANY-C]: "I found a good fare, sent it to the plant manager for approval, and waited. When he replied the next afternoon, the fare had jumped by 140 euros." / "Approvals always come too late." / "That happens maybe twice a month." | raised unprompted: yes (question was the open "Walk me through your last booking.")
  - [INT-003, COMPANY-C]: "I now send the approval request before I even search, with an estimate. Doesn't really work because the estimate is always off." (failed workaround) | raised unprompted: yes (answered the generic follow-up "What have you tried?")
  - [INT-004, COMPANY-A]: "Booking was quick, but then I waited on the approval from the head of service for a full day." / "The approval is always the bottleneck here." (second person at COMPANY-A; company already counted, count unchanged; no price increase mentioned this time; "My colleague has the same problem." is second-hand and adds no company) | raised unprompted: yes (question was the open "Tell me about your last booking.")
- Solution proposals (inspiration only):
  - [INT-001]: "An app where the boss can approve with one click on his phone."
  - [INT-002]: "I'd love automatic approval for anything under a limit, like 500 euros."
  - [INT-002]: book first, approve afterwards (asked internally; rejected by finance)
  - [INT-003]: "Maybe a chatbot that approves for the boss? I don't know." (tentative)
  - [INT-004]: "Let us book directly if it's within the policy. That would save so much time." (similar to INT-002's automatic approval under a limit, but tied to policy instead of an amount)
- Decision: DEC-001

## SIG-002: Bookings without a cost center are sent back by finance, which causes rework for the booker
- Type: problem
- Affected role(s): test-travel-booker, test-finance-controller
- Status: open
- Independent companies: 1 (COMPANY-A)
- Contradicts profile: no → confirms test-travel-booker relationship "Finance controller: needs receipts and cost centers; sends back bookings without cost center" [E0: industry assumption] and is consistent with test-finance-controller pain point "Missing receipts and cost centers delay the month-end close" [E0: industry assumption] (seen from the booker's side only)
- Evidence:
  - [INT-001, COMPANY-A]: "Finance wants the cost center on every booking. If I forget it, they send it back." | raised unprompted: yes (question was the open "Who else is involved?", not about cost centers)
- Solution proposals (inspiration only):
  - none
- Decision: –

## SIG-003: The approving team lead (line manager) is a separate role in the booking flow and is missing from the role register
- Type: role
- Affected role(s): team lead / line manager (not in register), test-travel-booker, test-finance-controller
- Status: open
- Independent companies: 1 (COMPANY-A)
- Contradicts profile: partially → test-finance-controller job "Enforce travel policy and pre-approve costs above a limit" [E0: industry assumption]: at COMPANY-A the trip approval is given by the traveler's team lead, and finance only appears as the recipient that checks the cost center. Consistent with test-travel-booker flow "wait for manager approval by email" [E0: industry assumption].
- Evidence:
  - [INT-001, COMPANY-A]: "Then I had to send the options to his team lead for approval. The team lead was traveling himself and answered two days later." | raised unprompted: yes
  - [INT-004, COMPANY-A]: "I waited on the approval from the head of service for a full day." (same company, so the count is unchanged. At COMPANY-A the approver is described as the "head of service" here and as the traveler's "team lead" in INT-001. The interview doesn't say whether the head of service is the traveler's line manager, so this confirms that someone outside finance approves at COMPANY-A but not the exact approver rule. See also SIG-005 and SIG-007: what decides who approves?) | raised unprompted: yes
- Solution proposals (inspiration only):
  - none
- Decision: –

## SIG-004: The traveler (requester) is a role in the booking flow and is missing from the role register
- Type: role
- Affected role(s): traveler / requester (not in register), test-travel-booker
- Status: open
- Independent companies: 1 (COMPANY-A)
- Contradicts profile: no → consistent with test-travel-booker flow "Request by email → ..." [E0: industry assumption]; the traveler is not described as a separate role anywhere
- Evidence:
  - [INT-001, COMPANY-A]: "Our sales guy needed to go to Hamburg. He emailed me" | raised unprompted: yes
- Solution proposals (inspiration only):
  - none
- Decision: –

## SIG-005: Trips above a cost limit must be approved by the managing director, a senior approver role that is missing from the role register
- Type: role
- Affected role(s): managing director as approver (not in register), test-travel-booker, test-finance-controller
- Status: open
- Independent companies: 1 (COMPANY-B)
- Contradicts profile: partially → test-finance-controller job "Enforce travel policy and pre-approve costs above a limit" [E0: industry assumption]: at COMPANY-B the above-limit approval is given by the managing director; finance appears only as the owner of the process rule (it refused "book first, approve afterwards"). Consistent with test-finance-controller relationship "controller wants every booking checked against policy first" [E0: industry assumption]. Related to SIG-003 (approver separate from finance), but the approver here is the managing director with an amount-based threshold, not the traveler's team lead; kept separate so COMPANY-B is not counted toward the team-lead role.
- Evidence:
  - [INT-002, COMPANY-B]: "I needed the managing director's OK because it was above 1,000 euros. He was in meetings all week." | raised unprompted: yes
  - [INT-002, COMPANY-B]: "I asked if I can book first and get approval afterwards. Finance said no." | raised unprompted: yes (answered the generic follow-up "What have you tried?")
- Solution proposals (inspiration only):
  - none
- Decision: –

## SIG-006: The travel policy is a long PDF, so the booker doesn't know what is allowed (e.g., hotel limits in big cities)
- Type: problem
- Affected role(s): test-travel-booker (policy owner not named in the interview)
- Status: decided
- Independent companies: 1 (COMPANY-C)
- Contradicts profile: no → confirms test-travel-booker pain point "Travel policy is a PDF nobody reads" [E0: industry assumption] and flow step "check travel policy in a PDF" [E0: industry assumption]
- Evidence:
  - [INT-003, COMPANY-C]: "The travel policy is a 12-page PDF. I don't really know what's allowed for hotels in big cities." | raised unprompted: yes (question was the open "What else bothers you?")
- Solution proposals (inspiration only):
  - none
- Decision: DEC-002

## SIG-007: The plant manager approves trips, an approver role that is missing from the role register
- Type: role
- Affected role(s): plant manager as approver (not in register), test-travel-booker, test-finance-controller
- Status: open
- Independent companies: 1 (COMPANY-C)
- Contradicts profile: partially → test-finance-controller job "Enforce travel policy and pre-approve costs above a limit" [E0: industry assumption]: at COMPANY-C the approval comes from the plant manager; finance is not mentioned in the interview. Consistent with test-travel-booker flow "wait for manager approval by email" [E0: industry assumption]. Related to SIG-003 (team lead/line manager) and SIG-005 (managing director above a cost limit), but the interview says neither whether the plant manager is the engineer's line manager nor whether an amount threshold applies; kept separate so COMPANY-C is not counted toward either of them without evidence. Worth asking in later interviews: what decides who approves (reporting line, amount, or site)?
- Evidence:
  - [INT-003, COMPANY-C]: "A flight to Vienna for our engineer. I found a good fare, sent it to the plant manager for approval, and waited." | raised unprompted: yes
- Solution proposals (inspiration only):
  - none
- Decision: –
