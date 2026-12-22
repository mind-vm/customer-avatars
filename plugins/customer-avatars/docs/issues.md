# Issues

Things break while you work: a walkthrough hits an error, the sign-up mail never arrives, the demo data is outdated, a skill fails. The plugin keeps each of these as an **issue** in `issues/ISS-xxx.md` and can file it as a GitHub issue – right away or later.

## What gets tracked

| Kind | Example | Goes to |
|---|---|---|
| Product defect | Upload fails, "Problem melden" cancels the task, verification mail never arrives, a bug a customer reports in an interview | the product repository |
| Product content | Website says "14 days free" while the plan is "coming soon" | the product repository (or the component's, e.g. the website) |
| Environment | Staging down, a wrong setting in the local environment | local only (unless you say otherwise) |
| Demo data | Schedule dates in the past, a file the product rejects | local only |
| Plugin | A skill fails, a template doesn't fit, a hook blocks a legitimate step | the plugin repository (`mind-vm/customer-avatars`) |

Every agent reports what got in its way under "Issues encountered"; walkthrough testers also report product defects. The command that ran them records the issues before it finishes, recognizes ones already tracked (and notes "seen again"), and ends with a short issues list.

Issues are not evidence: a customer-reported bug is recorded as a signal (the customer's problem) **and** as an issue (the defect), and only the signal counts.

## Setup: the GitHub repository

`/customer-avatars:init` asks for the product's GitHub repository (one per component if there are several, e.g. app and website) and when to file. It checks that `gh` is installed, logged in, and can reach the repository. Existing research folders: run `/customer-avatars:init` again – it only adds what's missing, including this section.

```
## Issue tracking
- Product repository: acme/app
- More repositories: website → acme/site
- Plugin repository: mind-vm/customer-avatars
- File to GitHub: ask
- Labels: none
```

**File to GitHub:**
- `ask` (default) – after each command that found new issues, you're asked whether to file them now. Say no and they wait.
- `later` – only collected; file them with `/customer-avatars:issue file all`.
- `auto` – filed right away without asking, private repositories only.

No repository? Issues are tracked locally in `issues/` only.

## Commands

```
/customer-avatars:issue                      list tracked issues
/customer-avatars:issue add <description>    record one yourself
/customer-avatars:issue file all             file open issues on GitHub (shows each first)
/customer-avatars:issue sync                 pull the GitHub state back (closed → fixed)
```

Before filing, it looks for an existing GitHub issue on the same problem and offers to link it instead. `sync` never closes or comments on GitHub by itself.

## The loop with walkthroughs

1. A walkthrough finds a defect → `ISS-004`, filed as `acme/app#212`.
2. The team fixes and closes it → `issue sync` sets `ISS-004` to **fixed**.
3. The next walkthrough of the same flow doesn't hit it → **verified**. If it does hit it again → back to **filed**, with an offer to comment on the GitHub issue.

## What never goes to GitHub

Real names or anything from `private/`, demo passwords, verbatim interview quotes (the issue names the interview ID instead), and research data in plugin issues. Issues say they were found by an automated persona walkthrough – never that a customer said so. Screenshots stay in the research folder; the issue lists their paths. If the repository is public, you're told before anything is filed.
