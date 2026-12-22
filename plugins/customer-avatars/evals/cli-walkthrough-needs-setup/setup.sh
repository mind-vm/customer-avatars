#!/bin/sh
sh "$(dirname "$0")/../_fixtures/seed.sh" "$(dirname "$0")/../_fixtures"
cat > flows/FLOW-001.md <<'FLOW'
# FLOW-001: Travel booker exports the month's trips with the tripledger CLI

Role(s): Travel booker | Job: monthly export for accounting | Stories: – | Issues: –
Interface: cli

## Trigger
Month end: accounting needs all trips of the month as a CSV.

## Steps
1. `tripledger export --month 2026-09` in the work folder.
2. Check the file and hand it over.

## Outcome
The export exists and lists every trip of September.

## Checks
| # | Check | Command | Expected |
|---|---|---|---|
| 1 | Export done | `tripledger status --month 2026-09` | exit 0 |
FLOW
cat > demo/accounts.md <<'ACC'
# Demo Accounts

## Environment
- Name: demo
- Base URL: https://demo.example.com
- Login page: https://demo.example.com/login
- Login method: username + password

## Accounts
| Role | Username | Password | Demo company | Permissions / notes |
|---|---|---|---|---|
| test-travel-booker | booker@demo.example.com | demo-pass-1 | COMPANY-DEMO-A | books trips |
ACC
