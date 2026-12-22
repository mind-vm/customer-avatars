# Walkthroughs

As soon as there is something clickable – a prototype, staging, or the live product – avatars can use it in a real browser, the way their role would, and review how well it fits their workflow. If the product is used on the command line (a CLI, configuration files, API calls), avatars can use it there too: see [Walkthroughs on the command line](#walkthroughs-on-the-command-line).

**Requires** `playwright-cli` on the machine for browser walkthroughs: `playwright-cli --version`.

## 1. Set up demo accounts and data

```
/customer-avatars:demo-setup
```

- **Accounts:** it asks for the demo URL, the login method, and one **demo** login per role, and stores them in `demo/accounts.md` (never in Git). Use demo accounts only – never real customer logins. Password logins work; SSO and 2FA need a demo account without them. For apps without passwords (e.g. "just enter a name"), note the display name per role.
- **Mailbox (optional):** if the demo environment catches its mail in a mailbox you can open in a browser (e.g. Mailpit on staging), `demo-setup` stores its URL and login too. The avatar then reads its own mail – invitations, password resets, confirmations – and follows the links, so those flows can be walked end to end. Without a mailbox, a step that waits for mail is reported as not finished. The mailbox login sees every address; the avatar is told to read only its own.
- **Demo data:** it works out which documents the flows need (receipts, invoices, photos, spreadsheets) including edge cases, and asks: provide your own, or generate synthetic ones? Synthetic files are realistic-looking PDFs and images marked "DEMO", listed in `demo/data/manifest.md`.

## 2. Run a walkthrough

```
/customer-avatars:walkthrough team-lead flows/FLOW-001.md
/customer-avatars:walkthrough all flows/FLOW-001.md
```

Each role runs twice, independently (configurable in `configuration.md`). The avatar logs in, works through the flow, uploads demo files, and takes screenshots. The result in `results/walkthroughs/<date>-<role>-<flow>/review.md`:

- **Fits my workflow** – what works, and why it matters to this role
- **Change requests** – each with a "because" tied to the role's workflow, and a priority
- **Where I would leave the tool** – e.g. "back to WhatsApp here"
- **Core value touched**
- **Issues found** – product defects anyone would see, listed separately and tracked as [issues](issues.md)
- **Stable / unstable** – found in both runs or only one
- **Compared with the previous walkthrough** – resolved, still open, new (when the same flow was walked before); fixed issues that don't show up again become verified

Change requests can become hypotheses (you confirm). Defects – and anything else that went wrong, like a login that failed or outdated demo data – become issues in `issues/`, and you're asked whether to file them on GitHub now or later (see [Issues](issues.md)).

## Walkthroughs on the command line

Some products are used in a terminal: a CLI with configuration files (plan, approve, apply), an admin CLI, or an API that a developer calls with `curl`. For those, a flow says so in its header:

```
Role(s): AI System Manager, CTO (approval) | Job: … | Stories: – | Issues: –
Interface: cli
```

`Interface:` is `browser` (default), `cli`, or `browser + cli` for a flow that uses both (see [Flows with several segments](#flows-with-several-segments)).

`/customer-avatars:walkthrough` then uses `persona-cli-tester` instead of the browser tester. It works the same way (profile, task, its own credentials, repeated runs, review from the role's point of view, stable/unstable, comparison with the previous walkthrough), but instead of a browser it gets:

- **The product's own programs and `curl`, nothing else.** They are named in the "Command line" section of `demo/accounts.md`, together with the URLs `curl` may call and the environment variables each role gets (e.g. a demo token):

  ```
  ## Command line
  - Programs: lz, neogateway
  - Allowed URLs: http://127.0.0.1:28090, http://127.0.0.1:28080
  - Environment variables: LZ_TOKEN, NEOGATEWAY_ADMIN_KEY
  - What the URLs are: 28090 = lz engine service, 28080 = gateway API
  - Runs in parallel: no
  - Reset before each run: none

  | Role | Variable | Value | Notes |
  |---|---|---|---|
  | ai-system-manager | LZ_TOKEN | lz_… | demo account admin@example.com |
  ```

  `/customer-avatars:demo-setup` asks for it when a flow has `Interface: cli`. The guard hook reads this section and blocks everything else: other programs (`cat`, `git`, `jq`), pipes, redirects, `$`, `..`, absolute paths, other hosts, and `curl` options that write or read local files or follow redirects.
- **A work folder per run** under `demo/work/<walkthrough>/run-<n>/` (ignored by Git), with a fresh copy of the demo files the flow needs, e.g. a configuration folder. The avatar runs programs only as `cd <work folder> && <program> …`, and lists, reads and edits only files in that folder – the way its role would change a configuration in an editor.
- **Hand-overs between roles.** If a flow's steps belong to more than one role (an AI System Manager prepares a change, the CTO approves it, the AI System Manager applies it), the walkthrough splits each run into segments. Each segment is a separate avatar with its own profile and credentials, in the same work folder; it gets the steps and changed files of the segment before it, never its review.
- **Checks of the resulting state.** A browser walkthrough only knows what the avatar saw; the main session also checks the state after each run, the way the auftragsbutler simulation reconciles through read use cases (see [Checks](#checks-of-the-resulting-state) for what a check may be, also for browser flows). The flow lists the checks:

  ```
  ## Checks
  | # | Check | Command | Expected |
  |---|---|---|---|
  | 1 | Nothing left to apply | `lz plan --detailed-exitcode` | exit 0 (plan empty) |
  | 2 | Team in the inventory | `lz inventory` | contains "einkauf" |
  ```

  Each check comes out **exact**, **differs**, or **not possible**. A check that differs although the avatar said the step worked is recorded as a product defect: the product said "done", the state says otherwise.

Runs go one after another by default: they usually change state that all of them share (one gateway, one service). Set "Runs in parallel: yes" only if each run has its own environment, and name a reset command if the environment has to be reset between runs. The review lists the commands and their key output where a browser walkthrough has screenshots; files the avatar changed are kept in `run-<n>/files/` (checked for credential values first).

## Flows with several segments

Some flows cross interfaces: a department head issues a key in the browser, the AI builder calls the API with that key (`curl`), and sees the costs in the browser again. Name the segments in the flow header:

```
Interface: browser + cli
Segments: 1 department-head browser steps 1–2 | 2 ai-builder cli steps 3–5 | 3 ai-builder browser step 6
```

Each segment is its own avatar with the right tester (`persona-tester` or `persona-cli-tester`), its own credentials and the hand-over of the segment before it (steps and changed files, never its review). Segments of a run run in order; flows with a cli segment run their runs one after another. Without a `Segments:` line a flow is split wherever the role changes.

**Hand-over values.** If a step produces something the next segment needs (a key the screen shows once), the flow says so and the avatar lists it under "Hand-over values". The main session keeps it in memory only, passes it into the next segment's prompt (for a command-line segment as the value of one of its environment variables, if the name matches), and writes `NAME=…` instead of the value into every saved file. Not covered yet: profiles are still passed in the prompt, not as a file.

## Checks of the resulting state

A check in a flow's "Checks" table has one of three commands, for browser flows as well as command-line flows:

- a program from the "Command line" section, run in the run's work folder;
- a read-only `curl` (GET/HEAD) against an allowed URL or the base URL of the environment, with the credentials of the role that did the last segment;
- `browser: <what to open and read>`, which the main session does itself in its own browser session and photographs.

Anything else is marked "not possible". The result is **exact**, **differs** or **not possible** as above.

## Things to know

- **Walkthroughs create real data** in the environment they use. Prefer staging; on a live site, mark everything "(DEMO)" and clean up afterwards.
- **One browser identity per segment.** Flows with several roles run as segments with hand-overs (see above), in the browser as well as on the command line.
- **Where the research folder is.** The session does not have to stand in it. The guard hook finds it from the working directory of each call upwards (each directory and its `docs/avatare`), then the same from `CLAUDE_PROJECT_DIR`; the first folder with a `configuration.md` marked "customer-avatars research folder" wins. Folders below any `demo/work/` are ignored, so the avatar cannot plant its own. If none is found, the command-line avatar is blocked and the message lists where the hook looked. Every other block names its reason and the command that was blocked (variable values hidden): for example the call must start with `cd <work folder> && …`, variables come after the `&&`, values have no quotes or spaces. In "Allowed URLs" a note in parentheses after a URL is ignored, commas inside it included.
- **Isolation:** the browser avatar can only drive the browser – one `playwright-cli` command per call (`&` or `=>` inside quotes is fine, chaining is not), no file access, uploads only from `demo/data/`, and it only gets its own role's login. The command-line avatar can only run the programs and URLs named in `demo/accounts.md`, only touches its work folder (absolute paths must lie in the research folder's own `demo/work/`; it can never write a `configuration.md` or `accounts.md`), and only gets its own role's variables.
- A walkthrough is still avatar output: it tells you where to look, not what customers think.
