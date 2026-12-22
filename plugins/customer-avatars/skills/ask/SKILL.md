---
name: ask
description: Interview one avatar (repeated runs, compared, transcript saved, hypotheses proposed)
argument-hint: <role> <question>
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Interview one avatar. Arguments: $ARGUMENTS
The first word is the role (file name in personas/ without .md); the rest is the question.

1. Read personas/<role>.md. If it doesn't exist, list the available roles from
   personas/ (excluding roles.md) and stop.
2. Read "Repeated runs for /ask" from configuration.md (default 2).
3. Call the `customer-avatars:persona` subagent that many times, **in parallel and independently**.
   Each prompt contains only:
   - "Your persona profile:" followed by the full profile text
   - "Task:" followed by the question
   Never include other runs' answers.
4. Compare the runs: which key statements appear in all runs (stable), which only
   in some (unstable), and where the runs contradict each other.
5. Save a transcript at results/<YYYY-MM-DD>-ask-<role>-<short-slug>.md. It starts
   with the confidence banner from the rules, then: role, profile version,
   question, date, every run verbatim, the comparison.
6. Show the user the confidence banner first, then a short summary of the answer,
   the comparison, and the "missing basis" questions.
7. Propose hypotheses from stable statements (format of ${CLAUDE_PLUGIN_ROOT}/templates/hypothesis.md,
   "Stable across repeated runs: yes", without IDs yet). Ask the user which to
   add. Only after confirmation, create one file per hypothesis in hypotheses/
   with the next HYP IDs.

Reminder: avatar statements are not customer evidence and never go into signals/.
