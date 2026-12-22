# Evidence and decisions

## The rules in plain language

- **Every statement has a source.** Each line in a profile carries an evidence level.
- **Avatars never change by themselves.** Only a decision by the team, applied with `apply-decision`, changes a profile.
- **One customer doesn't overturn anything.** Changing or refuting what a profile says needs 3 independent companies. Two people from the same company count once.
- **Problems count, solution ideas only inspire.** Customers know their problems well and their solutions less so.
- **What an avatar says is not evidence.** Avatar answers become hypotheses to test with real customers.
- **Behavior beats statements.** What customers do outweighs what they say.
- **Protect what customers love.** Each role's "core value – do not touch" is documented so changes don't break it.

## Evidence levels

| Level | Meaning | Example tag |
|---|---|---|
| **E0** | Industry assumption (AI knowledge) | `[E0: industry assumption]` |
| **E1** | Desk research, with URL | `[E1: https://…]` |
| **E2** | Interviews from 1–2 companies | `[E2: INT-007]` |
| **E3** | Confirmed by 3+ independent companies | `[E3: INT-003, INT-007, INT-012]` |
| **E4** | Observed behavior from 3+ companies | `[E4: USAGE-002, DELTA-005]` |

Each profile header shows two numbers:

- **Maturity** – share of statements at E2 or higher.
- **Critical assumptions tested** – how many of the assumptions the product depends on have been confirmed or refuted. This is the more important one.

## How evidence moves

```
interview ─► signal ─► (3 companies) ─► decision proposal ─► you decide ─► apply-decision ─► profile
    │                                                                                         ▲
    └────────────► profile-refresh (after each round, E2 only) ─► you decide ─► apply-decision ┘
```

- **Signal decisions** (via `decision-proposal`) can raise statements to E3/E4, rewrite them, or refute them. They need the threshold.
- **Refresh decisions** (via `profile-refresh`) only add new E2 statements, raise E0/E1 statements to E2 when an interview confirms them, and record contradictions. They never refute or rewrite.
- Refuted statements are never deleted; they move to the profile's "Refuted" section with the decision that refuted them.

## How to decide

Claude prepares decisions but **cannot make them** – the plugin blocks every attempt to set a decision, even when you ask for it. You decide by editing the file yourself:

1. Open `decisions/DEC-xxx.md` and read the proposal (options, evidence, impact).
2. Change these lines:
   ```
   - Decision: accepted          ← or: watch, rejected
   - Rationale: <why, in a sentence or two>
   - Decided by: <your name>
   ```
   If you chose a different option than the recommended one, adjust "Impact on profiles" to match.
3. Run `/customer-avatars:apply-decision DEC-xxx`. You see the planned profile changes as a diff and confirm.

What each decision does:

| Decision | Profiles | Signal |
|---|---|---|
| `accepted` | changed as described in "Impact on profiles" | set to `decided` |
| `watch` | unchanged | stays open, keeps collecting evidence |
| `rejected` | unchanged | set to `decided`; future proposals on the topic see the rejection |

A new role (e.g. "field worker" turned out to matter) also needs an accepted decision; then `/customer-avatars:add-role <name> DEC-xxx`.

## Hypotheses

Hypotheses (`hypotheses/HYP-xxx.md`) come from avatar output – `ask`, `panel`, `forecast`, `walkthrough`. They're marked "not customer evidence" and each has a test question for real customers. `next-interview-guide` puts open hypotheses into the next round; interviews then confirm or refute them via signals.
