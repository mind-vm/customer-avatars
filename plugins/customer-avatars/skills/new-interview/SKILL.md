---
name: new-interview
description: Turn raw interview notes from private/ into a pseudonymized interview file with the next ID
argument-hint: <private/raw-notes-file> [discovery | delta | churn]
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions). Record anything that goes wrong on the way as an issue (rules, "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Create an interview file from raw notes. Arguments: $ARGUMENTS

Raw notes (transcripts, notes with real names) live in private/, which Git ignores.
This command produces the pseudonymized file the analysts work with.

1. Read the raw file. If it's not under private/, warn: raw notes with real names
   belong in private/. Ask whether to continue.
2. Read private/pseudonyms.md (create it if missing, with a table
   `| Real name | Pseudonym | Kind (company/person) |`). This file never leaves
   private/.
3. Determine the frontmatter (${CLAUDE_PLUGIN_ROOT}/templates/interview.md): type (from the arguments,
   or ask), date, company, industry, company size, role (a file name from
   personas/roles.md, or "unclear"), interviewer. Take what the notes say; **ask
   the user** for anything missing. Don't guess the role if it's unclear.
4. Pseudonymize:
   - the interviewee's company → its existing pseudonym, or the next free
     COMPANY-X letter (COMPANY-A … COMPANY-Z, then COMPANY-AA …). "Free" means
     not used anywhere: check private/pseudonyms.md **and** grep every
     `COMPANY-` label in interviews/, usage-data/, signals/, and decisions/.
     If the notes might describe a company that already has a pseudonym (same
     industry and size), ask the user instead of guessing.
   - every person → a role label ("the interviewee", "their team lead",
     "PERSON-1") – never a real name
   - other companies (customers, suppliers, competitors): competitors and tools
     may stay by name (they're market facts); customers and partners of the
     interviewee get pseudonyms
   - remove contact details, email addresses, phone numbers, addresses
   Add new pseudonyms to private/pseudonyms.md. Interviewer names become
   labels too (PM-1, PM-2, …); reuse existing labels from interviews/.
5. Keep everything else verbatim, especially quotes. Don't summarize or clean up
   the customer's words; only fix obvious transcription noise.
6. Assign the next ID (INT-xxx for discovery, DELTA-xxx for delta and churn) and
   write interviews/discovery/INT-xxx.md or interviews/delta/DELTA-xxx.md with
   "analyzed: no".
7. Show the user the list of replacements (real → pseudonym is shown only in the
   chat, never written outside private/) and ask them to check that nothing
   identifying is left. Then suggest `/customer-avatars:analyze-interview` or `/customer-avatars:analyze-delta`.
