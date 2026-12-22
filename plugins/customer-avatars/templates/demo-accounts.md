# Demo Accounts

DEMO ACCOUNTS ONLY. Never put real customer logins here. This file lives at
`demo/accounts.md` and is ignored by Git.

## Environment
- Name: [staging / demo]
- Base URL: [https://demo.example.com]
- Login page: [https://demo.example.com/login]
- Login method: [username + password | SSO | 2FA – see notes]
- Reset: [how the demo data is reset between walkthroughs, or "manual"]

## Mailbox (optional)
Where the product's mail to the demo accounts can be read in a browser, e.g. a
mail catcher on staging. Leave out if there is none: then nothing that arrives
by mail (invitations, password resets, confirmations) can be walked through.
- Mailbox URL: [https://mail.demo.example.com]
- Mailbox login: [user / password, or "none"]
- Search for one address: [e.g. `/search?q=to:<address>`]

## Accounts
| Role | Username | Password | Demo company | Permissions / notes |
|---|---|---|---|---|
| [role file name from personas/roles.md] | [demo user] | [demo password] | [COMPANY-DEMO-A] | [e.g. can approve up to 1,000 EUR] |

## Command line (optional)
For flows with `Interface: cli`: the `persona-cli-tester` runs only these
programs (always as `cd <work folder> && <program> …`) and `curl` against these
URLs. The guard hook reads this section, so keep the labels as they are. Leave
the section out if the product has no command line.
- Programs: [lz, neogateway] (curl is always allowed, only against the URLs below)
- Allowed URLs: [http://127.0.0.1:28090, http://127.0.0.1:28080] (list the URLs separated by commas; a note in parentheses after a URL is ignored, commas inside it included)
- Environment variables: [LZ_TOKEN, NEOGATEWAY_ADMIN_KEY]
- What the URLs are: [e.g. 28090 = lz engine service, 28080 = gateway API]
- Runs in parallel: [no | yes] (no when a run changes state that all runs share, e.g. one gateway; default no)
- Reset before each run: [command the main session runs before each run, or "none"]

| Role | Variable | Value | Notes |
|---|---|---|---|
| [role file name] | [LZ_TOKEN] | [demo token] | [e.g. account admin@example.com, group lz-apply] |
