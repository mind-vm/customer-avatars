# Working in rounds

Customer research runs in rounds: prepare questions → interview → analyze → decide → update the avatars → prepare the next questions. `/customer-avatars:status` shows where you are.

## Discovery (before launch)

| Step | Command | What happens |
|---|---|---|
| 1. Prepare | `/customer-avatars:next-interview-guide` | Writes `guides/interview-round-<date>-discovery.md`: per role, questions for the untested critical assumptions, near-threshold signals, open contradictions, and open hypotheses. All questions ask about past behavior ("Tell me about the last time…"), never "Would you use…?". The first round can use `guides/first-interviews.md`. |
| 2. Interview | – | Get consent first (see [Data protection](data-protection.md)). Put raw notes or transcripts into `private/`. |
| 3. Capture | `/customer-avatars:new-interview private/<file>` | Replaces real names with pseudonyms (`COMPANY-A`, `PERSON-1`), asks for missing details (role, company size), and writes `interviews/discovery/INT-xxx.md`. The name mapping stays in `private/pseudonyms.md`. |
| 4. Analyze | `/customer-avatars:analyze-interview all` | Splits every interview into **problems** (with verbatim quotes) and **solution proposals** (inspiration only). Problems become signals in `signals/`, counted per **company** – two people from the same company count once. |
| 5. Clean up | `/customer-avatars:consolidate-signals` | Proposes merging signals that describe the same underlying problem; you confirm. |
| 6. Refresh | `/customer-avatars:profile-refresh all` | Proposes a refresh decision that adds this round's findings to the profiles as **E2** (evidence from 1–2 companies). |
| 7. Propose | `/customer-avatars:decision-proposal all` | For every signal that reached **3 independent companies**: a decision proposal with options (always incl. "change nothing" and "watch"). |
| 8. Decide | – (you) | Edit the decision files yourself – see [Evidence and decisions](evidence-and-decisions.md#how-to-decide). |
| 9. Apply | `/customer-avatars:apply-decision DEC-xxx` | Shows a diff of every profile change and waits for your OK. The only way profiles change. |
| 10. Hand off | `/customer-avatars:handoff DEC-xxx ../<product-repo>/` | For accepted decisions that change the product: writes a change `intent.md` for development, with customer quotes, core value to protect, and open questions. |

Then start the next round at step 1. Re-test changed flows with `/customer-avatars:panel` or a [walkthrough](walkthroughs.md).

## Post-launch

Once customers use the product, the questions change from "what's the problem?" to "where does our tool not fit your workflow?".

1. **Delta interviews** on the schedule in the plugin's `guides/post-launch-schedule.md` (2 weeks after start, 90 days, quarterly, and immediately on churn), with `guides/delta-interview.md`. Capture them with `/customer-avatars:new-interview private/<file> delta` (or `churn`).
2. **Usage data:** summarize analytics exports as `usage-data/USAGE-xxx.md` (template `templates/usage-data.md` in the plugin).
3. `/customer-avatars:analyze-delta all` – records every workflow step as in-tool or workaround, and separates workarounds the customer named themselves from those only found by asking. What customers value becomes a **core value** signal, so changes don't destroy it.
4. Consolidate, refresh, decide, and apply as in discovery. `/customer-avatars:next-interview-guide delta` prepares the next round.

## Forecasts and calibration

Before a feature release:

```
/customer-avatars:forecast Approval status view with reminders release: 2026-11-01
```

The avatars predict whether and how often they'd use it and where they'd drop off. After the calibration period (default 90 days):

```
/customer-avatars:calibrate
```

compares the forecast with usage data and delta interviews. Systematic misses ("the booker avatar overestimates adoption") become calibration signals – so you learn how far to trust each avatar.
