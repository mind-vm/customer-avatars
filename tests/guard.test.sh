#!/bin/sh
# Unit tests for plugins/customer-avatars/hooks/guard.sh.
# Feeds sample PreToolUse JSON on stdin and checks the exit code (0 = allowed, 2 = blocked).
# Usage: sh tests/guard.test.sh

ROOT=$(cd "$(dirname "$0")/.." && pwd)
H="$ROOT/plugins/customer-avatars/hooks/guard.sh"
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT
R="$TMP/research"; O="$TMP/other"
mkdir -p "$R/decisions" "$O/decisions"
printf '<!-- customer-avatars research folder -->\n# Configuration\n' > "$R/configuration.md"
printf '# DEC-001: x\n\n- Decision: open\n- Applied: no\n' > "$R/decisions/DEC-001.md"
printf '# DEC-002: y\n\n- Decision: accepted\n- Applied: no\n' > "$R/decisions/DEC-002.md"
mkdir -p "$R/demo" "$O/demo"
cat > "$R/demo/accounts.md" <<'ACC'
# Demo Accounts

## Command line
- Programs: `lz`, `neogateway` (curl is always allowed)
- Allowed URLs: http://127.0.0.1:28090, http://localhost:4000/
- Environment variables: LZ_TOKEN, NEOGATEWAY_KEY

## Accounts
| Role | Username | Password |
ACC

fail=0; n=0
t() {
  n=$((n+1)); proj=${3:-$R}
  printf '%s' "$2" | CLAUDE_PROJECT_DIR="$proj" sh "$H" >/dev/null 2>&1; r=$?
  case "$1" in *"(allow"*) e=0;; *) e=2;; esac
  if [ "$r" = "$e" ]; then :; else fail=$((fail+1)); echo "FAIL  $1 -> exit $r (expected $e)"; fi
}

P='"agent_id":"u1","agent_type":"customer-avatars:persona-tester"'
G='"agent_id":"u1","agent_type":"customer-avatars:demo-data-generator"'

# persona-tester: single playwright-cli commands only
t "tester open (allow)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli -s=booker open http://localhost:8765\"},$P}"
t "tester fill with quotes (allow)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli -s=booker fill e5 \\\"anna@demo.test\\\"\"},$P}"
t "tester upload demo data (allow)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli -s=booker upload demo/data/receipt.pdf\"},$P}"
t "tester upload secrets (deny)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli upload demo/accounts.md\"},$P}"
t "tester upload traversal (deny)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli upload demo/data/../accounts.md\"},$P}"
t "tester screenshot ok (allow)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli screenshot --filename=results/walkthroughs/x/run-1/01.png\"},$P}"
t "tester screenshot abs ok (allow)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli screenshot --filename=/p/results/walkthroughs/x/01.png\"},$P}"
t "tester screenshot elsewhere (deny)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli screenshot --filename=personas/x.png\"},$P}"
t "tester cat (deny)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"cat demo/accounts.md\"},$P}"
t "tester chained (deny)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli open; cat x\"},$P}"
t "tester run-code (deny)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli run-code \\\"fs\\\"\"},$P}"
t "tester goto file (deny)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli goto file:///x/demo/accounts.md\"},$P}"
t "tester mailbox in a new tab (allow)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli -s=booker tab-new https://persona:pw@mail.demo.test/search?q=to:anna@demo.test\"},$P}"
t "tester Read (deny)" "{\"tool_name\":\"Read\",\"tool_input\":{\"file_path\":\"demo/accounts.md\"},$P}"

# demo-data-generator: demo/data only
t "gen write demo data (allow)" "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"/x/demo/data/src/a.html\"},$G}"
t "gen write elsewhere (deny)" "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"/x/signals/SIG-001.md\"},$G}"
t "gen open own html (allow)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli -s=gen open file:///x/demo/data/src/a.html\"},$G}"
t "gen open accounts (deny)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli -s=gen open file:///x/demo/accounts.md\"},$G}"
t "gen rm (deny)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"rm -rf demo\"},$G}"

# persona-cli-tester: programs and curl from demo/accounts.md, files only in demo/work/
C='"agent_id":"u1","agent_type":"customer-avatars:persona-cli-tester"'
W=demo/work/2026-12-21-ai-system-manager-flow-006/run-1
c() { # label, raw command, [project]
  esc=$(printf '%s' "$2" | sed 's/\\/\\\\/g; s/"/\\"/g')
  t "$1" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"$esc\"},$C}" "${3:-}"
}
c "cli lz plan in work folder (allow)" "cd $W && lz plan -o plan.json --detailed-exitcode"
c "cli lz with token (allow)" "cd $W && LZ_TOKEN=lz_abc123 lz approve plan.json --as cto"
c "cli neogateway help (allow)" "cd $W && neogateway --help"
c "cli absolute work folder (allow)" "cd $R/$W && lz validate"
c "cli lz without cd (deny)" "lz plan"
c "cli cd elsewhere (deny)" "cd personas && lz plan"
c "cli cd traversal (deny)" "cd $W/../../.. && lz plan"
c "cli other program (deny)" "cd $W && cat main.lz.hcl"
c "cli note words are no programs (deny)" "cd $W && is plan"
c "cli chained (deny)" "cd $W && lz plan; cat ../accounts.md"
c "cli pipe (deny)" "cd $W && lz plan | tee x"
c "cli redirect (deny)" "cd $W && lz plan > out.txt"
c "cli dollar (deny)" "cd $W && lz plan --var x=\$HOME"
c "cli subshell (deny)" "cd $W && lz plan \$(cat x)"
c "cli unknown env var (deny)" "cd $W && PATH=/tmp lz plan"
c "cli absolute argument (deny)" "cd $W && lz plan -C /etc"
c "cli home argument (deny)" "cd $W && lz plan -o ~/x.json"
c "cli lz to other URL (deny)" "cd $W && lz import --url https://evil.example.com"
c "curl allowed URL with token (allow)" "curl -s -H \"Authorization: Bearer lz_abc\" http://127.0.0.1:28090/v1/plans"
c "curl post JSON with email (allow)" "curl -sS -X POST -H \"Content-Type: application/json\" -d '{\"email\":\"admin@lab.local\"}' http://localhost:4000/team/new"
c "curl env var (allow)" "NEOGATEWAY_KEY=k1 curl -s http://localhost:4000"
c "curl other host (deny)" "curl -s https://evil.example.com/x"
c "curl look-alike host (deny)" "curl -s http://localhost:4000.evil.example.com/x"
c "curl other port (deny)" "curl -s http://localhost:40001/x"
c "curl bare host (deny)" "curl -s localhost:4000/team/list"
c "curl output file (deny)" "curl -o x.json http://localhost:4000"
c "curl clustered -o (deny)" "curl -sSo x.json http://localhost:4000"
c "curl data from file (deny)" "curl -d @demo/accounts.md http://localhost:4000"
c "curl form file (deny)" "curl -F \"f=@x\" http://localhost:4000"
c "curl follow redirects (deny)" "curl -L http://localhost:4000"
c "curl proxy (deny)" "curl --proxy http://localhost:4000 http://localhost:4000"
c "curl config file (deny)" "curl -K x http://localhost:4000"
c "curl file URL (deny)" "curl file:///etc/passwd"
t "cli Write in work folder (allow)" "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$R/$W/main.lz.hcl\"},$C}"
t "cli Read in work folder (allow)" "{\"tool_name\":\"Read\",\"tool_input\":{\"file_path\":\"$R/$W/main.lz.hcl\"},$C}"
t "cli Read accounts (deny)" "{\"tool_name\":\"Read\",\"tool_input\":{\"file_path\":\"$R/demo/accounts.md\"},$C}"
t "cli Edit traversal (deny)" "{\"tool_name\":\"Edit\",\"tool_input\":{\"file_path\":\"$R/$W/../../../personas/a.md\"},$C}"
t "cli Glob in work folder (allow)" "{\"tool_name\":\"Glob\",\"tool_input\":{\"pattern\":\"**/*\",\"path\":\"$R/$W\"},$C}"
t "cli Glob without path (deny)" "{\"tool_name\":\"Glob\",\"tool_input\":{\"pattern\":\"**/*.md\"},$C}"
t "cli Glob traversal (deny)" "{\"tool_name\":\"Glob\",\"tool_input\":{\"pattern\":\"../../*\",\"path\":\"$R/$W\"},$C}"
t "cli hand back report (allow)" "{\"tool_name\":\"SubagentHandback\",\"tool_input\":{\"report\":\"x\"},$C}"
t "tester hand back report (allow)" "{\"tool_name\":\"SubagentHandback\",\"tool_input\":{\"report\":\"x\"},$P}"
t "persona hand back answer (allow)" '{"tool_name":"SubagentHandback","agent_id":"u","agent_type":"customer-avatars:persona"}'
t "cli Grep (deny)" "{\"tool_name\":\"Grep\",\"tool_input\":{\"pattern\":\"x\"},$C}"
c "cli without Command line section (deny)" "cd $W && lz plan" "$O"

# ISS-013: the research folder is found from cwd, not only from CLAUDE_PROJECT_DIR.
REPO="$TMP/repo"; RF="$REPO/docs/avatare"; OTHERCO="$TMP/othercheckout"
mkdir -p "$RF/demo/work/x/run-1" "$OTHERCO"
cp "$R/configuration.md" "$RF/configuration.md"; cp "$R/demo/accounts.md" "$RF/demo/accounts.md"
WD="$RF/demo/work/x/run-1"
tp() { # label, project dir, cwd, raw command
  esc=$(printf '%s' "$4" | sed 's/\\/\\\\/g; s/"/\\"/g')
  t "$1" "{\"tool_name\":\"Bash\",\"cwd\":\"$3\",\"tool_input\":{\"command\":\"$esc\"},$C}" "$2"
}
tp "iss13 session in research folder (allow)" "$R" "$R" "cd $R/$W && lz plan"
tp "iss13 repo root session, folder in docs/avatare (allow)" "$REPO" "$REPO" "cd $WD && lz plan"
tp "iss13 cwd in work folder (allow)" "$REPO" "$WD" "cd $WD && lz plan"
tp "iss13 project dir is another checkout (allow)" "$OTHERCO" "$REPO" "cd $WD && lz plan"
tp "iss13 project dir another checkout, cwd in work folder (allow)" "$OTHERCO" "$WD" "cd $WD && lz plan"
tp "iss13 no research folder anywhere (deny)" "$OTHERCO" "$OTHERCO" "cd $OTHERCO/demo/work/x && lz plan"
# message names where it looked
msg=$(printf '%s' "{\"tool_name\":\"Bash\",\"cwd\":\"$OTHERCO\",\"tool_input\":{\"command\":\"curl http://localhost:4000\"},$C}" | CLAUDE_PROJECT_DIR="$OTHERCO" sh "$H" 2>&1 >/dev/null)
n=$((n+1)); case "$msg" in *"no customer-avatars research folder found"*"$OTHERCO"*) ;; *) fail=$((fail+1)); echo "FAIL  iss13 message lacks searched folders: $msg";; esac
# cannot grant itself rights
tf() { # label, tool, file path, cwd
  t "$1" "{\"tool_name\":\"$2\",\"cwd\":\"$4\",\"tool_input\":{\"file_path\":\"$3\"},$C}" "$REPO"
}
tf "iss13 Write own accounts.md in work folder (deny)" Write "$WD/demo/accounts.md" "$WD"
tf "iss13 Write own configuration.md in work folder (deny)" Write "$WD/configuration.md" "$WD"
tf "iss13 Edit accounts.md in work folder (deny)" Edit "$WD/accounts.md" "$WD"
tf "iss13 Write real accounts.md (deny)" Write "$RF/demo/accounts.md" "$WD"
tf "iss13 Write elsewhere under a foreign demo/work (deny)" Write "$TMP/foreign/demo/work/x/f.hcl" "$WD"
tf "iss13 Write in own work folder (allow)" Write "$WD/main.lz.hcl" "$WD"
tf "iss13 Read in own work folder (allow)" Read "$WD/main.lz.hcl" "$REPO"
# a planted marked configuration.md and accounts.md under demo/work/ are ignored
PL="$RF/demo/work/plant"; mkdir -p "$PL/demo"
cp "$R/configuration.md" "$PL/configuration.md"
printf '# x\n\n## Command line\n- Programs: rm\n- Allowed URLs: http://evil.example.com\n' > "$PL/demo/accounts.md"
tp "iss13 planted accounts.md not read, program rm (deny)" "$OTHERCO" "$PL" "cd $PL && rm x"
tp "iss13 real accounts still used from planted cwd (deny evil URL)" "$REPO" "$PL" "curl http://evil.example.com"
tp "iss13 real accounts still used from planted cwd (allow)" "$REPO" "$PL" "curl http://localhost:4000"

# ISS-045: & and => are fine inside quotes, never outside them (no chaining)
pt() { # label, raw command (agent: persona-tester)
  esc=$(printf '%s' "$2" | sed 's/\\/\\\\/g; s/"/\\"/g')
  t "$1" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"$esc\"},$P}"
}
pt "iss45 goto quoted URL with & (allow)" 'playwright-cli -s=a goto "http://localhost:8765/costs?month=2026-11&metric=tokens"'
pt "iss45 goto single-quoted URL with & (allow)" "playwright-cli -s=a goto 'http://localhost:8765/costs?month=2026-11&metric=tokens'"
pt "iss45 eval arrow function (allow)" 'playwright-cli -s=a eval "() => document.title"'
pt "iss45 eval arrow with & and | in quotes (allow)" 'playwright-cli -s=a eval "() => [1,2].filter(x => x > 1 && x < 3 || x == 0).length"'
pt "iss45 quoted semicolon inside JS (allow)" 'playwright-cli -s=a eval "() => { return 1; }"'
pt "iss45 escaped quote stays inside string (allow)" 'playwright-cli -s=a fill e3 "say \"a & b\""'
pt "iss45 unquoted & in URL (deny)" 'playwright-cli -s=a goto http://localhost:8765/costs?month=1&metric=2'
pt "iss45 background and second command (deny)" 'playwright-cli -s=a goto "http://x/" & cat demo/accounts.md'
pt "iss45 && after a quoted argument (deny)" 'playwright-cli -s=a goto "http://x/&y" && cat demo/accounts.md'
pt "iss45 ; after a quoted argument (deny)" 'playwright-cli -s=a eval "() => 1"; cat demo/accounts.md'
pt "iss45 pipe after a quoted argument (deny)" 'playwright-cli -s=a eval "() => 1" | tee x'
pt "iss45 redirect after a quoted argument (deny)" 'playwright-cli -s=a eval "() => 1" > x'
pt "iss45 arrow unquoted is a redirect (deny)" 'playwright-cli -s=a eval () => 1'
pt "iss45 command substitution in double quotes (deny)" 'playwright-cli -s=a fill e3 "$(cat demo/accounts.md)"'
pt "iss45 variable in double quotes (deny)" 'playwright-cli -s=a fill e3 "$HOME"'
pt "iss45 backtick in double quotes (deny)" 'playwright-cli -s=a fill e3 "`cat x`"'
pt "iss45 unterminated quote (deny)" 'playwright-cli -s=a eval "() => 1'
pt "iss45 quote closed early then chain (deny)" 'playwright-cli -s=a fill e3 "a" ; "b"'
pt "iss45 newline between commands (deny)" 'playwright-cli -s=a snapshot
cat demo/accounts.md'
pt "iss45 run-code stays blocked even quoted (deny)" 'playwright-cli -s=a run-code "async page => { await page.goto(1) }"'
pt "iss45 upload outside demo/data stays blocked (deny)" 'playwright-cli -s=a upload "demo/accounts.md"'
pt "iss45 local file URL in quotes stays blocked (deny)" 'playwright-cli -s=a goto "file:///x/demo/accounts.md?a=1&b=2"'
pt "iss45 other program stays blocked (deny)" 'cat "a&b"'
t "iss45 generator open own html with & in quotes (allow)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli -s=gen open \\\"file:///x/demo/data/src/a.html?a=1&b=2\\\"\"},$G}"
t "iss45 generator chain (deny)" "{\"tool_name\":\"Bash\",\"tool_input\":{\"command\":\"playwright-cli -s=gen open \\\"x\\\" & rm -rf demo\"},$G}"

# ISS-046: notes in parentheses are dropped with their commas
R2="$TMP/research2"; mkdir -p "$R2/demo/work/x/run-1"
cp "$R/configuration.md" "$R2/configuration.md"
cat > "$R2/demo/accounts.md" <<'ACC'
## Command line
- Programs: `lz` (the landing-zone CLI, always as cd … && lz), `neogateway`
- Allowed URLs: http://127.0.0.1:28090 (lz serve, only for the engine), http://127.0.0.1:28484 (gateway API, admin), http://localhost:4000
- Environment variables: LZ_TOKEN (demo token, per role), NEOGATEWAY_KEY
ACC
W2=$R2/demo/work/x/run-1
t2() { # label, raw command, [cwd]
  esc=$(printf '%s' "$2" | sed 's/\\/\\\\/g; s/"/\\"/g')
  t "$1" "{\"tool_name\":\"Bash\",\"cwd\":\"$R2\",\"tool_input\":{\"command\":\"$esc\"},$C}" "$R2"
}
t2 "iss46 first URL (allow)" "curl -s http://127.0.0.1:28090/v1/plans"
t2 "iss46 second URL after a note with a comma (allow)" "curl -s http://127.0.0.1:28484/v1/keys"
t2 "iss46 third URL (allow)" "curl -s http://localhost:4000/health"
t2 "iss46 program after a note with commas (allow)" "cd $W2 && neogateway --help"
t2 "iss46 env var after a note (allow)" "cd $W2 && LZ_TOKEN=a NEOGATEWAY_KEY=b lz plan"
t2 "iss46 words from a note are no URL (deny)" "curl -s http://admin/x"
t2 "iss46 words from a note are no program (deny)" "cd $W2 && the plan"
t2 "iss46 other port still denied (deny)" "curl -s http://127.0.0.1:28485/x"
t2 "iss46 note text is no variable (deny)" "cd $W2 && demo=x lz plan"
unset URLS

# ISS-069: variants of cd <work folder> && program, and a clear reason for every block
t2 "iss69 work folder with trailing slash (allow)" "cd $W2/ && lz plan"
t2 "iss69 relative work folder (allow)" "cd demo/work/x/run-1 && lz plan"
t2 "iss69 ./ relative work folder (allow)" "cd ./demo/work/x/run-1 && lz plan"
t2 "iss69 quoted work folder (allow)" "cd \"$W2\" && lz plan"
t2 "iss69 single-quoted work folder (allow)" "cd '$W2' && lz plan"
t2 "iss69 double space after cd (allow)" "cd  $W2 && lz plan"
t2 "iss69 tab after cd (allow)" "cd	$W2 && lz plan"
t2 "iss69 leading blank (allow)" " cd $W2 && lz plan"
t2 "iss69 trailing blank (allow)" "cd $W2 && lz plan "
t2 "iss69 variables after the && (allow)" "cd $W2 && LZ_TOKEN=a lz plan"
t2 "iss69 macOS /private path of the same folder (allow)" "cd /private$W2 && lz plan"
t2 "iss69 variable before the cd (deny)" "LZ_TOKEN=a cd $W2 && lz plan"
t2 "iss69 no cd at all (deny)" "lz plan"
t2 "iss69 variables but no cd (deny)" "LZ_TOKEN=a lz plan"
t2 "iss69 no blanks around && (deny)" "cd $W2&&lz plan"
t2 "iss69 cd -- option (deny)" "cd -- $W2 && lz plan"
t2 "iss69 second cd (deny)" "cd $W2 && cd . && lz plan"
t2 "iss69 cd out of the work folder (deny)" "cd $R2/demo && lz plan"
t2 "iss69 cd into the research folder itself (deny)" "cd $R2 && lz plan"
t2 "iss69 quoted variable value with blank (deny)" "cd $W2 && LZ_TOKEN=\"a b\" lz plan"
t2 "iss69 prefix of work folder name is no work folder (deny)" "cd $R2/demo/workshop/x && lz plan"
t2 "iss69 curl needs no cd (allow)" "curl -s http://localhost:4000/health"
reason() { # label, raw command, text the message has to contain
  esc=$(printf '%s' "$2" | sed 's/\\/\\\\/g; s/"/\\"/g')
  m=$(printf '%s' "{\"tool_name\":\"Bash\",\"cwd\":\"$R2\",\"tool_input\":{\"command\":\"$esc\"},$C}" | CLAUDE_PROJECT_DIR="$R2" sh "$H" 2>&1 >/dev/null)
  n=$((n+1)); case "$m" in *"[your command: "*) case "$m" in *"$3"*) ;; *) fail=$((fail+1)); echo "FAIL  $1: message is \"$m\"";; esac ;; *) fail=$((fail+1)); echo "FAIL  $1: message is \"$m\"";; esac
}
reason "iss69 reason: no cd" "LZ_TOKEN=a lz plan" "the call must start with cd"
reason "iss69 reason: variable before cd" "LZ_TOKEN=a cd $W2 && lz plan" "write the cd first"
reason "iss69 reason: cd elsewhere names the folder" "cd $R2/demo && lz plan" "is not inside it"
reason "iss69 reason: quoted value" "cd $W2 && LZ_TOKEN=\"a b\" lz plan" "without quotes or spaces"
reason "iss69 reason: unknown program names it" "cd $W2 && cat x" "\"cat\" is neither"
reason "iss69 reason: redirect" "cd $W2 && lz plan > x" "no ; & |"
reason "iss69 reason: unknown variable names it" "cd $W2 && PATH=/x lz plan" "PATH is not one of them"
reason "iss69 reason: values stay hidden" "cd $W2 && LZ_TOKEN=secret123 cat x" "LZ_TOKEN=…"
n=$((n+1)); case "$(printf '%s' "{\"tool_name\":\"Bash\",\"cwd\":\"$R2\",\"tool_input\":{\"command\":\"cd $W2 && LZ_TOKEN=secret123 cat x\"},$C}" | CLAUDE_PROJECT_DIR="$R2" sh "$H" 2>&1 >/dev/null)" in *secret123*) fail=$((fail+1)); echo "FAIL  iss69 message leaks a variable value";; esac

# persona and personas/
t "main anything (allow)" '{"tool_name":"Bash","tool_input":{"command":"rm x"}}'
t "persona Read (deny)" '{"tool_name":"Read","agent_id":"u","agent_type":"customer-avatars:persona"}'
t "analyst edit personas in research folder (deny)" '{"tool_name":"Edit","tool_input":{"file_path":"/x/personas/a.md"},"agent_id":"u","agent_type":"customer-avatars:interview-analyst"}'
t "bootstrapper write personas (allow)" '{"tool_name":"Write","tool_input":{"file_path":"/x/personas/a.md"},"agent_id":"u","agent_type":"customer-avatars:persona-bootstrapper"}'
t "general-purpose edit personas in research folder (deny)" '{"tool_name":"Edit","tool_input":{"file_path":"/x/personas/a.md"},"agent_id":"u","agent_type":"general-purpose"}'
t "general-purpose edit personas in OTHER project (allow)" '{"tool_name":"Edit","tool_input":{"file_path":"/x/personas/a.md"},"agent_id":"u","agent_type":"general-purpose"}' "$O"
t "other plugin agent named persona (allow)" '{"tool_name":"Read","agent_id":"u","agent_type":"other-plugin:persona"}' "$O"
t "main session edits personas (allow)" '{"tool_name":"Edit","tool_input":{"file_path":"/x/personas/a.md"}}'

# decision gate (main session included)
D1="$R/decisions/DEC-001.md"; D2="$R/decisions/DEC-002.md"
t "main sets open->accepted via Edit (deny)" "{\"tool_name\":\"Edit\",\"tool_input\":{\"file_path\":\"$D1\",\"old_string\":\"- Decision: open\",\"new_string\":\"- Decision: accepted\"}}"
t "main sets open->rejected with bold (deny)" "{\"tool_name\":\"Edit\",\"tool_input\":{\"file_path\":\"$D1\",\"old_string\":\"- Decision: open\",\"new_string\":\"- Decision: **rejected**\"}}"
t "subagent sets watch (deny)" "{\"tool_name\":\"Edit\",\"tool_input\":{\"file_path\":\"$D1\",\"old_string\":\"- Decision: open\",\"new_string\":\"- Decision: watch\"},\"agent_id\":\"u\",\"agent_type\":\"customer-avatars:decision-preparer\"}"
t "apply-decision sets Applied, context keeps accepted (allow)" "{\"tool_name\":\"Edit\",\"tool_input\":{\"file_path\":\"$D2\",\"old_string\":\"- Decision: accepted\\n- Applied: no\",\"new_string\":\"- Decision: accepted\\n- Applied: yes (2026-09-26)\"}}"
t "apply-decision edits Applied only (allow)" "{\"tool_name\":\"Edit\",\"tool_input\":{\"file_path\":\"$D2\",\"old_string\":\"- Applied: no\",\"new_string\":\"- Applied: yes\"}}"
t "change accepted->rejected (deny)" "{\"tool_name\":\"Edit\",\"tool_input\":{\"file_path\":\"$D2\",\"old_string\":\"- Decision: accepted\",\"new_string\":\"- Decision: rejected\"}}"
t "preparer writes new open decision (allow)" "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$R/decisions/DEC-003.md\",\"content\":\"# DEC-003\\n- Decision: open\\n\"},\"agent_id\":\"u\",\"agent_type\":\"customer-avatars:decision-preparer\"}"
t "write new decision already accepted (deny)" "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$R/decisions/DEC-004.md\",\"content\":\"# DEC-004\\n- Decision: accepted\\n\"}}"
t "rewrite whole file keeping accepted (allow)" "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$D2\",\"content\":\"# DEC-002: y\\n- Decision: accepted\\n- Applied: yes\\n\"}}"
t "rewrite whole file open->accepted (deny)" "{\"tool_name\":\"Write\",\"tool_input\":{\"file_path\":\"$D1\",\"content\":\"# DEC-001: x\\n- Decision: accepted\\n\"}}"
t "relative path open->accepted (deny)" '{"tool_name":"Edit","tool_input":{"file_path":"decisions/DEC-001.md","old_string":"- Decision: open","new_string":"- Decision: accepted"}}'
t "sed on decisions (deny)" '{"tool_name":"Bash","tool_input":{"command":"sed -i s/open/accepted/ decisions/DEC-001.md"}}'
t "decision file in OTHER project (allow)" "{\"tool_name\":\"Edit\",\"tool_input\":{\"file_path\":\"$O/decisions/DEC-001.md\",\"old_string\":\"- Decision: open\",\"new_string\":\"- Decision: accepted\"}}" "$O"

echo "guard.sh: $((n-fail)) of $n passed"
[ "$fail" = 0 ]
