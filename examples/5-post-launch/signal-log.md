# Signal Log

Threshold for decision readiness: 3 independent companies (see CLAUDE.md)

Entry format: templates/signal.md. Count companies, not people. Avatar statements never count.

## SIG-001: Cost centers per trip are missing from the export, so bookers keep a manual Excel sheet for finance
- Type: delta
- Affected role(s): test-travel-booker, test-finance-controller
- Status: open
- Independent companies: 1 (COMPANY-D)
- Contradicts profile: no → confirms test-travel-booker "Finance controller: needs receipts and cost centers; sends back bookings without cost center" [E0: industry assumption] and partly "Current tools: ... an Excel list of travel requests" [E0: industry assumption] (in DELTA-001 the Excel sheet serves cost-center reporting to finance, not request tracking)
- Evidence:
  - [DELTA-001, COMPANY-D]: "Finance needs cost centers per trip, and your export doesn't have them. I didn't even think about it anymore, it's just what I do every Friday. Takes about an hour." | raised unprompted: no (uncovered only in the cross-check)
  - Workflow step: "I open our Excel sheet and type in the trip and cost center, and at month-end I email that sheet to finance." | In tool: no | Instead: manual Excel sheet + email to finance
  - Figure: about 1 hour per week (every Friday)
- Solution proposals (inspiration only):
  - [DELTA-001]: none stated by the customer
- Decision: –

## SIG-002: Hotel search does not show company-negotiated corporate rates, so hotels are booked outside the tool
- Type: delta
- Affected role(s): test-travel-booker
- Status: open
- Independent companies: 1 (COMPANY-D)
- Contradicts profile: no → not covered in profile (profile flow "search options in 2–3 portals" [E0: industry assumption] is consistent with booking outside a single tool)
- Evidence:
  - [DELTA-001, COMPANY-D]: "We have negotiated rates with two hotel chains, and your tool doesn't know them. So I book hotels on the chain's own website and just enter the price in your tool for approval." | raised unprompted: yes (named in answer to the direct delta question; also named in the opening: "the hotel search doesn't show our corporate rates")
  - Workflow step: search hotel / book hotel | In tool: partly (approval only) | Instead: book on hotel chain website, enter price manually in tool for approval
- Solution proposals (inspiration only):
  - [DELTA-001]: none stated by the customer
- Decision: –

## SIG-003: One-click mobile approval cuts approval time from days to minutes
- Type: core-value
- Affected role(s): test-travel-booker
- Status: decision-ready
- Independent companies: 3 (COMPANY-D, COMPANY-E, COMPANY-F)
- Contradicts profile: no → confirms pain point "Approvals take days, and prices rise in the meantime" [E2: INT-900] and supports assumption "Would switch to a single booking tool if it saves time on approvals" [E0]; observed behavior (USAGE-001) replaces the profile flow step "wait for manager approval by email" [E0: industry assumption] for these companies
- Evidence:
  - [DELTA-001, COMPANY-D]: "The one-click approval is great." / "My boss approves from his phone in minutes now, that alone is worth it." / "Before, I waited days." | raised unprompted: yes (opening question "what went well")
  - Workflow step: send for approval | In tool: yes | Instead: –
  - [USAGE-001, COMPANY-D, COMPANY-E, COMPANY-F] (observed behavior, E4-type, period 2026-05-01 – 2026-08-31): "Mobile one-click approval" "Used for 88 % of approvals across all three companies; median approval time dropped from 26 h to 40 min." | Note: figures are aggregated across the three companies; no per-company breakdown in the input
- Solution proposals (inspiration only):
  - –
- Decision: –

## SIG-004: Bookers skip the "Policy check before booking" feature; it is opened on almost no bookings
- Type: delta
- Affected role(s): test-travel-booker, test-finance-controller
- Status: decision-ready
- Independent companies: 3 (COMPANY-D, COMPANY-E, COMPANY-F)
- Contradicts profile: yes → contradicts test-travel-booker flow step "check travel policy in a PDF" before searching [E0: industry assumption] (observed: bookers do not use a policy check before booking in the tool) and test-finance-controller relationship "controller wants every booking checked against policy first" [E0: industry assumption] (not reflected in booker behavior); consistent with test-travel-booker pain point "Travel policy is a PDF nobody reads" [E0: industry assumption]. Also deviates from forecast FCST-001 ("yes", "on most bookings") – for the calibrator, not counted here.
- Evidence:
  - [USAGE-001, COMPANY-D] (observed behavior, period 2026-05-01 – 2026-08-31): "opened on 4 % of bookings; bookers skip it"
  - [USAGE-001, COMPANY-E] (observed behavior): "opened on 2 % of bookings"
  - [USAGE-001, COMPANY-F] (observed behavior): "never opened"
  - Workflow step: check booking against travel policy | In tool: no (feature exists, not used) | Instead: not visible in usage data
  - Underlying problem: unknown – usage data shows the behavior, not the reason; no customer quote on why the check is skipped
  - Context (not evidence for this signal): [DELTA-001, COMPANY-D]: "We have a new travel policy since June, stricter hotel limits." – COMPANY-D has a stricter policy yet opens the check on only 4 % of bookings
- Solution proposals (inspiration only):
  - [USAGE-001]: none (usage data)
- Decision: –

## SIG-005: Travel-booker avatar overestimates adoption of new features that address its E0 pain points (predicted "most bookings", observed 0–4 %)
- Type: calibration
- Affected role(s): test-travel-booker
- Status: open
- Independent companies: 3 (COMPANY-D, COMPANY-E, COMPANY-F)
- Contradicts profile: yes → the forecast was derived from pain point "Travel policy is a PDF nobody reads" [E0: industry assumption] and job "Book train, flight, and hotel for colleagues within policy" [E0: industry assumption]; observed behavior does not show bookers acting on policy compliance before booking. Also contradicts flow step "check travel policy in a PDF" [E0: industry assumption] as a step bookers actually perform. The pain point itself is not refuted. Related: SIG-004 (the behavior itself); this signal concerns forecast accuracy.
- Evidence:
  - [FCST-001]: test-travel-booker "yes / on most bookings / none expected", rationale based only on [E0: industry assumption]
  - [USAGE-001, COMPANY-D] (observed behavior, period 2026-05-01 – 2026-08-31): "opened on 4 % of bookings; bookers skip it"
  - [USAGE-001, COMPANY-E] (observed behavior): "opened on 2 % of bookings"
  - [USAGE-001, COMPANY-F] (observed behavior): "never opened"
  - Contrast: [USAGE-001, COMPANY-D/E/F]: "Mobile one-click approval" used for 88 % of approvals in the same period, so low adoption is feature-specific, not general
  - Reason for skipping: unknown (no customer statement)
  - Limitation: one forecast about one feature; recheck the pattern when later forecasts are calibrated
- Solution proposals (inspiration only):
  - none (usage data). Calibrator note: in future booker forecasts, treat E0-based "will be used on most occasions" as low confidence and name the entry point as a candidate drop-off point.
- Decision: –

## SIG-006: Forecast for the finance-controller avatar relied on booker behavior without naming it as a dependency or risk
- Type: calibration
- Affected role(s): test-finance-controller, test-travel-booker
- Status: open
- Independent companies: 0 for controller behavior (no controller data); the booker-side dependency failed in 3 companies (COMPANY-D, COMPANY-E, COMPANY-F) per USAGE-001
- Contradicts profile: not determinable → relationship "Travel booker: wants fast approvals; controller wants every booking checked against policy first" [E0: industry assumption]; the controller's wish is not reflected in booker behavior, but the controller's own behavior is unobserved
- Evidence:
  - [FCST-001]: test-finance-controller "yes (indirectly)", drop-off "none expected"; the indirect use depends on bookers running the check
  - [USAGE-001, COMPANY-D, COMPANY-E, COMPANY-F]: bookers open the check on 0–4 % of bookings
  - No data on finance-controller use or review of the feature
- Solution proposals (inspiration only):
  - none. Calibrator note: collect controller-side usage data and do a delta interview with a finance controller before judging this role's forecast accuracy.
- Decision: –
