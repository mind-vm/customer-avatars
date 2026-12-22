---
name: issue
description: Track issues found while working – product defects, environment and demo-data problems, plugin problems – as issues/ISS-xxx.md, file them as GitHub issues (now or later), and sync their state back. Use when something is broken, to file tracked issues, or to check which filed issues were fixed.
argument-hint: [list | add <description> | file <ISS-xxx … | all> | sync]
---

Read `${CLAUDE_PLUGIN_ROOT}/skills/rules/SKILL.md` first unless it is already in context (evidence rules, IDs, write permissions, and the section "Issues"). This skill works in a research folder: if `configuration.md` with the line "customer-avatars research folder" is missing in the current project, stop and suggest `/customer-avatars:init`.

Work with tracked issues. Arguments: $ARGUMENTS

Read the "Issue tracking" section of configuration.md. If it is missing, say so,
suggest `/customer-avatars:init` (it adds the section to existing folders), and
treat every target as "local" until then – `list` and `add` still work.

## list (default, no arguments)
Read-only. Table of all issues in issues/ grouped by status (open, filed, fixed,
then the rest collapsed to a count): ID | title | kind | severity | target |
GitHub | last seen. Then next steps:
- open issues with a GitHub target → `/customer-avatars:issue file all`
- filed issues → `/customer-avatars:issue sync`
- fixed issues found in a walkthrough → re-run that walkthrough to verify

## add <description>
Record one issue the user describes, following "Recording issues" in the rules.
Ask for what's missing and can't be derived (kind, target when there are several
repositories, what was expected). Then offer to file it as in `file`.

## file <ISS-xxx … | all>
Files issues as GitHub issues. "all" = every issue with status open and a target
that is a repository (not "local").
1. Check `gh auth status` and, per target repository,
   `gh repo view <repo> --json nameWithOwner,visibility,hasIssuesEnabled`.
   If gh is missing, not logged in, or the repository is unreachable, stop and
   say what to fix (e.g. `! gh auth login`). The issues stay open and tracked.
2. Per issue, look for an existing GitHub issue on the same problem:
   `gh issue list -R <repo> --state all --search "<3–5 key words>" --limit 10`.
   If one matches, propose linking it instead of creating a new one.
3. Build title and body per "Filing to GitHub" in the rules. Show the user every
   title and body, the target repository, its visibility, and which ones would
   only be linked. **Wait for confirmation** (the user may drop or edit single
   issues). Filing publishes – never file without this step, unless
   configuration.md says "File to GitHub: auto" and the repository is private.
4. Create each with `gh issue create -R <repo> --title … --body-file <tmp file>`
   (plus `--label` for configured labels that exist in the repository; check
   with `gh label list -R <repo>` and don't create labels without asking).
5. Update each record: "GitHub: <repo>#<number>", Status "filed", and a History
   line with the date and URL. Show the list of URLs.

## sync
Read-only on GitHub. For every issue with status filed or fixed:
`gh issue view <number> -R <repo> --json state,stateReason,closedAt,url`.
- closed as completed → Status "fixed" (still needs verification, e.g. by
  re-running the walkthrough that found it)
- closed as not planned → Status "wontfix"
- open again after being "fixed" → Status "filed", History line
Add a History line for every change. Never close, reopen, or comment on GitHub
issues here; if the user wants that, show the exact `gh` command and run it only
after they confirm. Finish with the changes and the walkthroughs worth
re-running.
