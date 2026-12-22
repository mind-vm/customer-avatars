#!/bin/sh
# Local checks for the customer-avatars plugin. No CI needed.
#   sh scripts/check.sh            fast checks: manifest validation + guard hook unit tests
#   sh scripts/check.sh --evals    also run the eval suite (runs Claude; takes minutes and costs tokens)
# `make ci` runs the fast checks; run --evals yourself when skills, agents,
# hooks, templates or evals changed.

set -u
ROOT=$(cd "$(dirname "$0")/.." && pwd)
PLUGIN="$ROOT/plugins/customer-avatars"
# The customer-avatars marketplace sits at the repository root.
REPO=$ROOT
cd "$ROOT" || exit 1
status=0

step() { printf '\n== %s\n' "$1"; }

step "Validate plugin and marketplace"
claude plugin validate --strict "$PLUGIN" || status=1
claude plugin validate "$REPO" || status=1

step "Guard hook unit tests"
sh "$ROOT/tests/guard.test.sh" || status=1

if [ "${1:-}" = "--evals" ]; then
  step "Eval suite (plugins/customer-avatars/evals)"
  # --scaffold runs the cases' own setup scripts (authored in this repo).
  claude plugin eval "$PLUGIN" \
    --scaffold --trust-plugin --ablation none --no-publish \
    --concurrency 3 --threshold "${EVAL_THRESHOLD:-0.75}" \
    --allow-tools Write Edit Agent \
    --json "$PLUGIN/evals/results/last-run.json" || status=1
fi

if [ "$status" = 0 ]; then step "All checks passed"; else step "CHECKS FAILED"; fi
exit $status
