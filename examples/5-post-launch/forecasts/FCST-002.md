# FCST-002: Corporate hotel rates – the tool imports negotiated hotel rates so bookers can book them directly

Forecast date: 2026-09-26 | Release: 2026-11-01 | Comparison due: 2027-01-30

Verbatim avatar answers: [results/2026-09-26-forecast-FCST-002.md](../results/2026-09-26-forecast-FCST-002.md)

## Prediction per role
| Role | Will it be used? | Frequency | Expected drop-off point | Rationale (with evidence) |
|---|---|---|---|---|
| test-travel-booker | partly | Hotel bookings only, several times a week, if the rate appears in the normal search | (1) Setup: if the booker has to collect, upload, or maintain the rates; (2) speed: if finding the rate is slower than the usual 2–3 portals; (3) the rates don't cover the hotels colleagues actually use; (4) direct bookings without a cost center get sent back by finance | Doesn't address the main pain, slow approvals and rising prices [E2: INT-900]. Dislikes long onboarding [E2: INT-900]. Books hotels daily within policy [E0: industry assumption]. Books in 5-minute gaps [E0: industry assumption]. Uses 2–3 portals today [E0: industry assumption]. Finance sends back bookings without a cost center [E0: industry assumption]. No budget power, so the feature won't drive purchase [E0: industry assumption]. |
| test-finance-controller | partly (indirectly) | Weekly, through pre-approvals; doesn't book personally | (1) No DATEV export or cost-center assignment on these bookings; (2) "book directly" bypasses the pre-approval or policy check; (3) imported rates are wrong or out of date, so bookers go back to other channels | KPI is travel cost per employee [E0: industry assumption]. Out-of-policy bookings are found only after the trip, so the feature helps only if the negotiated rate is the policy default [E0: industry assumption]. Pre-approves costs weekly [E0: industry assumption]. Missing receipts and cost centers delay the close [E0: industry assumption]. Little patience for tools without export [E0: industry assumption]. DATEV export decides budget approval [E0: unproven assumption]. |

Forecast notes (from the main session, not avatar statements):
- The controller's forecast depends on bookers using the feature. Calibrate both roles together. FCST-001 had the same kind of dependency and did not name it.
- Calibration history: FCST-001 showed the booker avatar overestimating adoption of a feature that rested on E0 (proposed calibration signal, not yet decided). Treat the booker's "several times a week" as low confidence, and watch the search entry point as a likely drop-off point.
- Both avatars say they have no basis for whether customers have negotiated hotel rates at all. That precondition is the biggest unknown and should go into the interview guide.
- To calibrate the controller, you need controller-side data: approvals of these bookings, DATEV exports, and cost-center completeness. You also need a delta interview with a finance controller.

## Actual behavior (after 90 days)
[Filled in by the calibrator]

## Deviations and patterns
[Filled in by the calibrator]

## Proposed calibration signals
[Filled in by the calibrator; entered into the signal log by /calibrate after user confirmation]
