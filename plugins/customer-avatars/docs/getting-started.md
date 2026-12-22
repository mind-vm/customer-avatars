# Getting started

This walks you through the first hour: from an empty folder to three customer avatars you can question, and a first interview guide. The example product is Doables, a shared task-list app.

## 1. Create a research folder

Every product gets its own research folder – ideally its own private Git repository. The plugin holds the logic; the folder holds only your research data.

```
mkdir ~/dev/doables-research && cd ~/dev/doables-research && git init
claude
/customer-avatars:init Doables
```

`init` creates the folder structure, `configuration.md`, `product-intent.md`, and a `.gitignore` that keeps `private/` and demo logins out of Git. It also asks for the product's GitHub repository, where issues found along the way can be filed (see [Issues](issues.md)); "none" is fine.

> Always start Claude **inside** the research folder. The plugin looks for `configuration.md` there.

## 2. Describe the product

Open `product-intent.md` and fill in:

- **Product idea** – who has which problem, and how you solve it (one sentence)
- **Target market** – industries, company or group size, region
- **Why now**, **success criteria**, **non-goals**
- **Competitors and alternatives** – including "Excel", "WhatsApp group", and "doing nothing"

Rough is fine. Mark guesses as assumptions; the whole point of the system is to replace them with evidence later.

## 3. Build the avatars

```
/customer-avatars:bootstrap
```

1. Claude proposes a **role register**: the roles involved in buying and using your product (user, buyer, approver, administrator, recipient), per segment. For Doables that was team lead, household organizer, task contributor, plus some candidates.
2. **You confirm or correct it.** Split, merge, drop, or promote roles – roles are a result of research, not a given.
3. Claude researches each active role on the web (competitors, reviews, job postings, forums, regulation) and writes a profile per role in `personas/`. Every statement carries a source tag: `[E0: industry assumption]` or `[E1: <URL>]`.
4. It lists each role's **critical assumptions** – the statements most product decisions depend on – and writes `guides/first-interviews.md` to test them.

This takes 10–20 minutes. The profiles start at **0 % E2+**: nothing is backed by a real customer yet.

## 4. Ask the avatars

```
/customer-avatars:ask team-lead How do you split the week's work today?
/customer-avatars:panel Should tasks be assignable to people who haven't joined yet?
```

- `ask` questions one role twice, independently, and compares the answers.
- `panel` asks every role and shows where they agree and where they clash.
- Every answer starts with a warning line like `⚠ Avatar output, not customer evidence – team-lead: 0 % E2+, critical assumptions tested 0 of 10`. At low numbers, treat the answer as a guess.
- When an avatar says **"I have no basis for that – you should ask real customers"**, that's a valuable answer: it's a question for your next interview.
- Useful answers can be saved as **hypotheses** (`hypotheses/HYP-xxx.md`) – you confirm which.

## 5. Write flows and test them

Describe your key workflows as flows in `flows/FLOW-001.md` (template in the plugin's `templates/flow.md`): trigger, steps, outcome, edge cases. Then:

```
/customer-avatars:panel flows/FLOW-001.md
```

Once there is something clickable, let the avatars use it for real – see [Walkthroughs](walkthroughs.md).

## 6. Talk to real customers

Use `guides/first-interviews.md` for the first interviews, then continue with [Working in rounds](rounds.md). From here on, `/customer-avatars:status` always tells you what to do next.
