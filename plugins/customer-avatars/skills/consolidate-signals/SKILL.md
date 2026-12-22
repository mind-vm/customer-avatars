---
name: consolidate-signals
description: Find signals that describe the same underlying problem and merge them after confirmation
argument-hint: [role]
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Consolidate signals. Arguments: $ARGUMENTS (optional: only signals affecting this role)

1. Read every file in signals/ with status open or decision-ready (optionally only
   those affecting the named role).
2. Group signals that describe the **same underlying problem**, even if the
   wording, symptom, or proposed solution differs. Typical cases:
   - symptom and cause of the same problem ("waiting for approval" / "chasing
     approvers")
   - the same pattern with different specifics per company (three different
     approver roles → "who approves varies by company")
   - a delta signal and a problem signal about the same workflow step
   Do **not** group signals that merely touch the same area but are different
   problems (e.g. "approval is slow" vs. "approval limit is too low").
3. For each proposed merge, show:
   - the signals and their companies
   - the proposed merged title (the underlying problem in one sentence)
   - the combined company count, and whether it reaches the threshold
   - why they are the same problem, and what would be lost by merging
4. **Stop and ask** which merges to apply (all, some, none, or with a changed
   title).
5. For each confirmed merge:
   - Keep the lowest SIG ID as the target. Update its title, type, and affected
     roles; take over all evidence lines and solution proposals from the others;
     set "Independent companies" to the union (each company once); set status
     "decision-ready" if the threshold is reached; add a History line
     "<date>: merged SIG-x, SIG-y (reason)".
   - Set every other signal to status "merged" with "Merged into: SIG-xxx" and a
     History line. Don't delete them.
   - If a merged signal already had a decision, don't merge it; report it instead.
6. Report the result and suggest `/customer-avatars:decision-proposal <SIG-ID>` for signals that
   became decision-ready.
