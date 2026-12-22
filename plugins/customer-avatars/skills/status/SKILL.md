---
name: status
description: Overview of roles, maturity, signals, decisions, hypotheses, forecasts, and unanalyzed interviews
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Show the current state of the repo. Read only; change nothing. Missing or empty
folders are normal (e.g. before /bootstrap) – report them as "none yet", never as
an error. Ignore examples/.

Collect:
1. **Intent:** is product-intent.md filled in (does it still contain only the template
   placeholders in square brackets)?
2. **Roles:** from personas/roles.md (if present) every role with status, and from
   each profile its version, maturity, and critical assumptions tested. Recompute
   both numbers (maturity: share of evidence tags E2–E4 among all tags, excluding
   "Refuted"; critical assumptions: confirmed + refuted out of all listed) and
   flag any difference from the header.
3. **Signals** in signals/: count by status (ignore "merged"); list decision-ready
   signals with company count, and open signals with 2+ companies ("close to
   threshold").
4. **Possible duplicates:** open signals whose titles or affected roles look like
   the same underlying problem. If there are any, suggest `/customer-avatars:consolidate-signals`.
5. **Decisions** in decisions/: open ones (need a team decision), and accepted
   ones with "Applied: no" (need /apply-decision).
6. **Refresh due:** per role, analyzed interviews not cited anywhere in the
   profile. If any, suggest `/customer-avatars:profile-refresh <role>`.
7. **Hypotheses** in hypotheses/ with status open or "in interview guide".
8. **Forecasts** in forecasts/ whose "Comparison due" date has passed and whose
   "Actual behavior" is unfilled.
9. **Issues** in issues/ (see the rules, "Issues"): open ones by target, filed
   ones, fixed ones not yet verified. If configuration.md has no "Issue
   tracking" section, say so and suggest `/customer-avatars:init` to add it.
10. **Unanalyzed input:** files in interviews/discovery/, interviews/delta/, and
   usage-data/ with "analyzed: no"; raw files in private/ that look like interview
   notes not yet turned into interviews (suggest `/customer-avatars:new-interview`).

Output compact tables, then a "Next steps" list naming the concrete commands to run
(e.g. `/customer-avatars:analyze-interview all`, `/customer-avatars:consolidate-signals`, `/customer-avatars:profile-refresh all`,
`/customer-avatars:decision-proposal SIG-004`, `/customer-avatars:apply-decision DEC-002`, `/customer-avatars:next-interview-guide`,
`/customer-avatars:issue file all`, `/customer-avatars:issue sync`).
