# FLOW-001: [name]

Role(s): [...] | Job: [...] | Stories: [...] | Issues: [links to the team's issue tracker]
Interface: [browser | cli | browser + cli] (default browser; cli runs the walkthrough with `persona-cli-tester`)
Segments: [optional, needed for browser + cli: `1 <role> browser steps 1–2 | 2 <role> cli steps 3–5 | 3 <role> browser step 6`; otherwise one segment per change of role]

## Trigger
[What prompts the role to start the flow?]

## Steps
1. [...]
2. [...]

## Outcome
[What is done at the end?]

## Errors and edge cases
- [...]

## Open questions
- [...]

## Checks (optional)
State the product should be in after the flow, read by the main session after
each run (with the credentials of the role that did the last segment), for
browser flows as well as cli flows. A command is one of: a program from the
"Command line" section of demo/accounts.md (run in the run's work folder), a
read-only `curl` against an allowed URL or the base URL, or `browser: <what to
open and read>` (the main session looks at it in the app).
| # | Check | Command | Expected |
|---|---|---|---|
| 1 | [e.g. nothing left to apply] | [`lz plan --detailed-exitcode`] | [exit 0] |
| 2 | [e.g. the key shows up in the key list] | [`curl -s -H "Authorization: Bearer $TOKEN" <allowed URL>/keys`] | [status 200, contains the key name] |
| 3 | [e.g. the costs page shows the call] | [`browser: open /costs, read the newest row`] | [the new key's row] |
