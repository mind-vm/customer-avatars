---
name: handoff
description: Turn an accepted decision into a change intent (intent.md) for the product's development workflow – problem, outcome, affected users, constraints, open questions, each traced to interviews, signals, and profiles. Use when a decision with impact on features or flows should go to the product team or a coding agent.
argument-hint: <DEC-xxx> [target path, e.g. ../tripledger/intents/]
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Hand a decision over to development. Arguments: $ARGUMENTS

This is the bridge from customer research to an AI-native development workflow,
where each change starts as a committed `intent.md` that later becomes `spec.md`
and `plan.md`. The research folder supplies what such an intent usually lacks:
evidence from customers instead of the originator's opinion.

1. Read decisions/DEC-xxx.md. Refuse if:
   - the decision is not `accepted` ("Only accepted decisions are handed off."),
   - "Impact on features/flows" is empty or says none – nothing to build; say so.
   It doesn't have to be applied yet, but mention it if "Applied" is still "no".
2. Collect the evidence:
   - the triggering signal(s) with companies, verbatim quotes, and solution
     proposals
   - the affected profiles: the statements the decision touches (with evidence
     tags), their "Core value – do not touch", maturity, and critical assumptions
     tested
   - open hypotheses and walkthrough reviews in results/walkthroughs/ about the
     same topic (clearly marked as avatar output, not evidence)
   - the options the team rejected in this decision and in earlier rejected
     decisions on the same topic
3. Write the intent from `${CLAUDE_PLUGIN_ROOT}/templates/change-intent.md`:
   - **Problem** in the customers' words, with 1–3 verbatim quotes. Never invent
     or paraphrase quotes.
   - **Proposed outcome** as a state for the users, not a solution. Customer
     solution proposals go under Constraints as inspiration only.
   - **Evidence strength line** with the numbers of the affected profiles; add
     "Mostly assumptions – validate before building big" below 30 % maturity or
     when fewer than half the critical assumptions are tested.
   - **Open questions**: everything the evidence doesn't settle, plus the
     profiles' untested critical assumptions that this change depends on.
   - Keep pseudonyms (COMPANY-X) – never real names.
4. Save it:
   - default: handoffs/DEC-xxx-intent.md in the research folder
   - if a target path is given (e.g. the product repository), write
     `<target>/intent.md` – or `<target>/DEC-xxx-intent.md` if an intent.md
     already exists there. Don't overwrite anything; ask first.
5. Add a line to the decision's "Issues" field: "Hand-off: <path to the intent>".
   (Only that field – never the Decision line.)
6. Show the intent and suggest the next step in the product repository: review
   and commit it, then create the spec from it.
