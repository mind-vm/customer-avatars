# FCST-001: Policy check before booking

Forecast date: 2026-04-20 | Release: 2026-05-01 | Comparison due: 2026-07-30

## Prediction per role
| Role | Will it be used? | Frequency | Expected drop-off point | Rationale (with evidence) |
|---|---|---|---|---|
| test-travel-booker | yes | on most bookings | none expected | The policy is a PDF nobody reads, so an automatic check helps [E0: industry assumption] |
| test-finance-controller | yes (indirectly) | monthly review | none expected | Out-of-policy bookings are only found after the trip [E0: industry assumption] |

## Actual behavior (after 90 days)
Calibrated: 2026-09-26. Data period: USAGE-001 covers 2026-05-01 – 2026-08-31 (release + 122 days, which includes the 90-day window).

| Role | Used? | Observed frequency | Observed drop-off point | Sources |
|---|---|---|---|---|
| test-travel-booker | practically no | COMPANY-D: opened on 4 % of bookings ("bookers skip it"); COMPANY-E: opened on 2 % of bookings; COMPANY-F: never opened | At the entry point: the feature is not opened on 96–100 % of bookings | USAGE-001 (COMPANY-D, COMPANY-E, COMPANY-F) |
| test-finance-controller | no data | No data. USAGE-001 reports feature opens per booking, not use by finance controllers or a monthly review. No delta interview with a finance controller exists (DELTA-001 was with a travel booker and does not mention the policy check). | no data | none |

Context, not evidence for use or non-use:
- DELTA-001 (COMPANY-D): "We have a new travel policy since June, stricter hotel limits." COMPANY-D has a stricter policy since June, yet the check is opened on only 4 % of its bookings (USAGE-001).
- Why bookers skip the check is unknown. Neither the usage data nor DELTA-001 contains a reason (see also SIG-004).

## Deviations and patterns

**test-travel-booker**
- Deviation: The forecast said "yes, on most bookings, no drop-off expected." Observed: 0–4 % of bookings in all three companies, with drop-off at the entry point. This is a large deviation in the same direction for 3 of 3 independent companies (USAGE-001).
- Pattern: **Overestimates use of a new feature.** The avatar went from a pain point ("The policy is a PDF nobody reads", [E0: industry assumption]) straight to adoption of a feature that addresses it. The observed behavior fits the pain point better than the forecast does: bookers do not read the policy, and they do not open the in-tool policy check either. The forecast rationale rested only on E0.
- Contrast (observation, not an explanation): In the same companies and period, "Mobile one-click approval" was used for 88 % of approvals (USAGE-001). So the low use is not general unwillingness to use new features in the tool. The difference between the two features is not explained by the data.
- Caveat: This is one forecast about one feature. That the pattern is "systematic" is plausible but can't be confirmed until more forecasts are calibrated.

**test-finance-controller**
- Deviation: Can't be assessed. There is no data on controller behavior (see above).
- Structural observation (from the forecast text, not from data on the controller): The forecast marked controller use as "yes (indirectly)", so it depends on bookers running the check. The booker side of that dependency is not happening (USAGE-001), but whether and how controllers benefit or review is unobserved. The forecast did not name this dependency as a risk ("none expected"). **Possible pattern: overlooks dependencies on other roles.** It is recorded as a proposal below, but it is weak because it rests on one forecast and on booker data only.
- Data gap: To calibrate this role, we need usage data on controller-side views or reviews and a delta interview with a finance controller.

## Proposed calibration signals

### Proposed signal 1
## SIG-xxx: Travel-booker avatar overestimates adoption of new features that address its E0 pain points (predicted "most bookings", observed 0–4 %)
- Type: calibration
- Affected role(s): test-travel-booker
- Status: decision-ready
- Independent companies: 3 (COMPANY-D, COMPANY-E, COMPANY-F)
- Contradicts profile: yes → The forecast was derived from pain point "Travel policy is a PDF nobody reads" [E0: industry assumption] and job "Book train, flight, and hotel for colleagues within policy" [E0: industry assumption]. Observed behavior does not show that bookers act on policy compliance before booking. It also contradicts flow step "check travel policy in a PDF" [E0: industry assumption] as a step bookers actually perform. The pain point itself is not refuted.
- Evidence:
  - [USAGE-001, COMPANY-D] (observed behavior, 2026-05-01 – 2026-08-31): "opened on 4 % of bookings; bookers skip it" vs. FCST-001 "yes / on most bookings / none expected"
  - [USAGE-001, COMPANY-E] (observed behavior): "opened on 2 % of bookings"
  - [USAGE-001, COMPANY-F] (observed behavior): "never opened"
  - Contrast: [USAGE-001, COMPANY-D/E/F]: "Mobile one-click approval" used for 88 % of approvals in the same period. Low adoption is feature-specific, not general.
  - Reason for skipping: unknown (no customer statement)
  - Limitation: one forecast and one feature. Recheck the pattern when later forecasts are calibrated.
- Solution proposals (inspiration only):
  - none (usage data). Calibrator note: in future booker forecasts, treat E0-based "will be used on most occasions" as low confidence, and name the entry point as a candidate drop-off point.
- Decision: –

### Proposed signal 2
## SIG-xxx: Forecast for the finance-controller avatar relied on booker behavior without naming it as a dependency or risk
- Type: calibration
- Affected role(s): test-finance-controller, test-travel-booker
- Status: open
- Independent companies: 0 for controller behavior (no controller data). The booker-side dependency failed in 3 companies (COMPANY-D, COMPANY-E, COMPANY-F) per USAGE-001.
- Contradicts profile: not determinable → relationship "Travel booker: wants fast approvals; controller wants every booking checked against policy first" [E0: industry assumption]. The controller's wish is not reflected in booker behavior, but the controller's own behavior is unobserved.
- Evidence:
  - [FCST-001]: controller "yes (indirectly)", drop-off "none expected". The indirect use depends on bookers running the check.
  - [USAGE-001, COMPANY-D, COMPANY-E, COMPANY-F]: bookers open the check on 0–4 % of bookings
  - No data on finance-controller use or review of the feature
- Solution proposals (inspiration only):
  - none. Calibrator note: collect controller-side usage data and do a delta interview with a finance controller before judging this role's forecast accuracy.
- Decision: –
