---
name: forecast
description: Before a feature release, let the affected avatars predict usage and store a forecast
argument-hint: <feature description> [release: YYYY-MM-DD] [roles: role-a, role-b]
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Create a forecast. Arguments: $ARGUMENTS

1. Determine the feature description, the release date (ask if missing), and the
   roles (those named after "roles:", otherwise all active roles – confirm with the
   user which ones are affected).
2. Call the `customer-avatars:persona` subagent for each role **in parallel and independently**,
   with the full profile text and this task:
   "Feature: <description>. Predict honestly: Will you use it (yes/partly/no)? How
   often? Where would you drop off or stop using it? Why – with evidence tags from
   your profile."
3. Read the calibration period from configuration.md (default 90 days). Create
   forecasts/FCST-xxx.md from ${CLAUDE_PLUGIN_ROOT}/templates/forecast.md with the next FCST ID. Put the
   confidence banner from the rules at the top, then: forecast date today, release
   date, "Comparison due" = release + period, and one table row per role with the
   prediction and its evidence.
4. Save the verbatim answers under results/<YYYY-MM-DD>-forecast-FCST-xxx.md (also
   starting with the banner) and link that file from the forecast.
5. Show the banner and the table, and remind the team to run `/customer-avatars:calibrate` after the
   due date.
