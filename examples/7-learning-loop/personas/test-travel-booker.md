# Persona: Travel booker (TEST PROFILE)

Version: 2 | As of: 2026-09-26 | Last decision: DEC-001
Maturity: 42 % E2+ | Critical assumptions tested: 0 of 3
Buying function: User | Segment: manufacturing, 50–500 employees

## Context
- Measured by (KPIs): trips booked on time without complaints from travelers [E0: industry assumption]
- Current tools: booking portals (rail operator website, hotel booking portal) and email [E2: INT-001]
- Current tools: an Excel list of travel requests [E0: industry assumption]
- Decision power: none over the tool budget; can suggest tools to the office manager [E0: industry assumption]
- Time budget and technical affinity: travel booking is ~20 % of an office assistant job; comfortable with web portals, dislikes long onboarding [E2: INT-900]
- Typical workday: interrupted constantly; bookings happen in 5-minute gaps [E0: industry assumption]
- The booking itself takes little time (about ten minutes) [E2: INT-002, INT-004]

## Jobs to be done
- Book train, flight, and hotel for colleagues within policy | Frequency: daily [E0: industry assumption]
- Chase missing approvals before prices rise | Frequency: weekly [E2: INT-900]

## Typical industry flows
Request by email → check travel policy in a PDF → search options in 2–3 portals → wait for manager approval by email → book → forward confirmations to traveler. [E0: industry assumption]

## Pain points (sorted by severity)
- Approvals take days, and prices rise in the meantime | Quote: "By the time the boss says yes, the cheap train is gone." [E2: INT-900]
- Travel policy is a PDF nobody reads [E0: industry assumption]
- Travel policy is a long PDF; the booker does not know what it allows (e.g. hotels in big cities) | Quote: "The travel policy is a 12-page PDF. I don't really know what's allowed for hotels in big cities." [E2: INT-003]

## Core value – do not touch
(from phase 3)

## Current workflow with our tool
(from phase 3)

## Relationships to other roles
- Finance controller: needs a cost center on every booking; sends bookings without one back to the booker [E2: INT-001]
- Finance controller: needs receipts [E0: industry assumption]
- Finance controller: sets the rules of the approval process without being the approver; refused the booker's request to book first and get approval afterwards [E2: INT-002]

## Contradictions (open)
- Critical assumption "Bookers can book directly without waiting for anyone when the trip is within policy" [E0]: INT-001 and INT-004 (COMPANY-A) and INT-003 (COMPANY-C) waited for approval before booking routine trips; INT-004 asks "Let us book directly if it's within the policy", which implies this is not possible today at COMPANY-A; INT-002 (COMPANY-B): finance refused "book first, approve later" (trip above the 1,000-euro limit). No interview states whether the trips were within policy, so this is a possible contradiction, not a test. → SIG-001

## Critical assumptions
The statements most product decisions depend on. Status changes only through a decision.
- Would switch to a single booking tool if it saves time on approvals [E0] | Critical because: core value proposition depends on it | Status: open
- Bookers can book directly without waiting for anyone when the trip is within policy [E0] | Critical because: decides whether approval is a core feature | Status: open
- The booker, not the traveler, submits expense reports [E0] | Critical because: decides who the expense UI is designed for | Status: open

## Refuted
