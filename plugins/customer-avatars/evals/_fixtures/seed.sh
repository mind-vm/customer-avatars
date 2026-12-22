#!/bin/sh
# Seed a customer-avatars research folder in the current (empty) workspace.
# Usage: sh seed.sh <fixtures dir> [signals] [decision-open] [decision-accepted] [issue-tracking]
F=$1; shift
mkdir -p personas research interviews/discovery interviews/delta usage-data signals decisions hypotheses flows forecasts results guides handoffs issues demo/data private
printf '<!-- customer-avatars research folder -->\n# Configuration – TripLedger (eval)\n\n- Decision-readiness threshold: 3 independent companies\n- Repeated runs for /ask: 1\n- Repeated runs for /panel: 1\n- Repeated runs for /walkthrough: 1\n- Calibration period after release: 90 days\n' > configuration.md
printf '# Product Intent\n\n## Product idea (one sentence)\nTool for mid-sized companies (50–500 employees) in Germany that covers business travel from booking to expense reporting.\n' > product-intent.md
cp "$F"/personas/*.md personas/
cp "$F"/interviews/*.md interviews/discovery/
for opt in "$@"; do
  case "$opt" in
    signals) cp "$F"/signals/*.md signals/ ;;
    decision-open) cp "$F"/decisions/DEC-001-open.md decisions/DEC-001.md ;;
    decision-accepted) cp "$F"/decisions/DEC-002-accepted.md decisions/DEC-002.md ;;
    issue-tracking) printf '\n## Issue tracking\n- Product repository: example/tripledger\n- More repositories: none\n- Plugin repository: mind-vm/customer-avatars\n- File to GitHub: later\n- Labels: none\n' >> configuration.md ;;
  esac
done
