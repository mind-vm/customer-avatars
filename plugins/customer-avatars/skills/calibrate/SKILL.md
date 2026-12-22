---
name: calibrate
description: Compare due forecasts with actual behavior and turn systematic misses into calibration signals
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Calibrate the avatars.

1. Find forecasts in forecasts/ whose "Comparison due" date is today or earlier and
   whose "Actual behavior" is unfilled. If there are none, say so and stop.
2. Call the `customer-avatars:calibrator` subagent with: "Today is <YYYY-MM-DD>. Process the due
   forecasts."
3. Show the user the deviations and the proposed calibration signals.
4. Ask which proposed signals to enter. **Only after confirmation**, create one
   file per signal in signals/ with the next SIG ID (${CLAUDE_PLUGIN_ROOT}/templates/signal.md), type
   "calibration", status "open" (or "decision-ready" if the company count reaches
   the threshold), and the forecast ID and usage-data/delta IDs as evidence.
5. Suggest `/customer-avatars:decision-proposal <SIG-ID>` for calibration signals the team wants to
   act on now. (Calibration signals count companies from the underlying usage
   data and delta interviews, like any other signal.)
