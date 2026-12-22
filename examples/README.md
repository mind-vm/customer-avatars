# Worked Example (from the acceptance tests)

Everything here was produced by running the commands on **made-up test data** while building the system (2026-09-26). It shows what the output looks like. It is not evidence about any real market and is ignored by all commands.

Examples 2–6 were produced before the switch to one file per signal, decision, and hypothesis, so they still show the old single `signal-log.md` / `decisions.md` format and the old profile header. Example 7 shows the current format and the learning loop.

| Folder | Command(s) | What to look at |
|---|---|---|
| [2-avatar-interviews](2-avatar-interviews/) | `/ask`, `/panel` | Two handwritten test profiles; answers with evidence tags, "no basis" answers, run comparison, and a panel showing the booker-vs-controller conflict |
| [3-cold-start](3-cold-start/) | `/bootstrap` | Sample intent (business travel tool for German mid-sized companies), role register, three E0/E1 profiles with real URLs, desk research, first interview guide |
| [4-discovery](4-discovery/) | `/analyze-interview`, `/decision-proposal`, `/apply-decision` | Four interviews (three companies + a second person from COMPANY-A). SIG-001 counts 3 companies, not 4. DEC-001 (accepted) raised the booker's pain point to E3 (profile version 2); DEC-002 (rejected) changed no profile |
| [5-post-launch](5-post-launch/) | `/analyze-delta`, `/calibrate`, `/forecast` | Delta interview with one prompted and one unprompted workaround, core value as its own signal, a calibrated forecast (FCST-001) and a new one (FCST-002) |
| [6-walkthrough](6-walkthrough/) | `/demo-setup`, `/walkthrough` | Synthetic demo documents (hotel invoices incl. CHF and missing VAT ID, receipt photos, train ticket, travel policy), and the booker avatar's walkthrough of [demo-site](demo-site/) with screenshots, change requests, and product defects |
| [7-learning-loop](7-learning-loop/) | `/new-interview`, `/analyze-interview`, `/consolidate-signals`, `/profile-refresh`, `/apply-decision`, `/next-interview-guide`, `/walkthrough` | Current file format (one file per signal/decision). A raw note with real names became the pseudonymized INT-005; three different approver roles became one role signal; a planted duplicate (SIG-005) was merged; a refresh decision (DEC-001) took the booker from 20 % to 42 % E2+; the next interview guide targets the untested critical assumptions. `walkthrough-comparison/` shows two runs against [demo-site-v2](demo-site-v2/) (cost center added, photos accepted), compared with the earlier walkthrough: both fixes reported as resolved |
| [demo-site](demo-site/) | – | A tiny fake expense app with deliberate gaps (no cost center field, PDF-only upload) to test walkthroughs. Serve it with `python3 -m http.server 8765 --directory examples/demo-site`; logins are in `6-walkthrough/demo/accounts.example.md` |

Known quirks of the test data, flagged by the agents themselves:
- The test profiles cite `INT-900`, which doesn't exist. It was a placeholder to give the profile some E2 statements.
- The discovery interviews are dated after the test date.
