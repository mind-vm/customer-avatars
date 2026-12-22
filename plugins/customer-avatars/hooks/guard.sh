#!/bin/sh
# PreToolUse guard for the customer-avatars plugin (see the rules skill, "Write permissions").
# Runs in every project where the plugin is enabled, so it only acts on
#  - calls from this plugin's own subagents (agent_type "customer-avatars:<name>"), and
#  - writes to personas/ inside a research folder (configuration.md with the marker).
# 1. persona may not use any tool: it works only from the profile text in its prompt.
# 2. persona-tester may only drive the browser via playwright-cli, one command per
#    call (a quoted & ; | < > or => is fine, an unquoted one is not): uploads only
#    from demo/data/, screenshots only into results/walkthroughs/, no local file URLs.
# 2b. persona-cli-tester (research folder found via find_research_folder) may run the product's programs (as `cd <work folder> && …`) and
#    curl, both only as named in the "Command line" section of demo/accounts.md
#    (Programs, Allowed URLs, Environment variables), and read and write files
#    only in its work folder under demo/work/. Every block names its reason and
#    the command (variable values hidden).
# 3. demo-data-generator may run Bash only for playwright-cli (rendering files) and
#    write only into demo/data/.
# 4. In a research folder, only the main session and persona-bootstrapper may write
#    to personas/.
# 5. In a research folder, no Claude session may set a decision to accepted, watch,
#    or rejected (decision gate); a person does that by editing the file.
# POSIX shell only, no jq.

input=$(cat)

field() {
  printf '%s' "$input" | grep -o "\"$1\"[[:space:]]*:[[:space:]]*\"[^\"]*\"" | head -n 1 | sed 's/.*:[[:space:]]*"\(.*\)"$/\1/'
}

# JSON string value that may contain escaped quotes (e.g. a Bash command).
field_escaped() {
  printf '%s' "$input" | grep -oE "\"$1\"[[:space:]]*:[[:space:]]*\"([^\"\\\\]|\\\\.)*\"" | head -n 1 | sed -E 's/^"[^"]*"[[:space:]]*:[[:space:]]*"//; s/"$//'
}

deny() {
  echo "$1" >&2
  exit 2
}

in_research_folder() {
  project=${CLAUDE_PROJECT_DIR:-$(field cwd)}
  [ -f "$project/configuration.md" ] && grep -q "customer-avatars research folder" "$project/configuration.md" 2>/dev/null
}

# 5. Decision gate (all sessions, main included): only a person sets a decision
#    to accepted, watch, or rejected – by editing decisions/DEC-xxx.md themselves.
#    Claude may create decisions with "Decision: open" and update other fields.
decided='Decision:[[:space:]]*\**(accepted|watch|rejected)'
tool_name=$(field tool_name)
case "$tool_name" in
  Write|Edit|MultiEdit)
    path=$(field file_path)
    case "$path" in
      decisions/*.md|*/decisions/*.md)
        if in_research_folder; then
          [ -f "$path" ] || path="${CLAUDE_PROJECT_DIR:-$(field cwd)}/$path"
          if [ "$tool_name" = "Edit" ]; then
            new_val=$(field_escaped new_string | grep -oE "$decided" | head -n 1)
            old_val=$(field_escaped old_string | grep -oE "$decided" | head -n 1)
          else
            new_val=$(printf '%s' "$input" | grep -oE "$decided" | head -n 1)
            old_val=$(grep -oE "$decided" "$path" 2>/dev/null | head -n 1)
          fi
          if [ -n "$new_val" ] && [ "$new_val" != "$old_val" ]; then
            echo "Blocked: only a person decides. Setting \"$new_val\" in a decision file must be done by a team member editing the file directly (principle 2, decision gate). Claude may only write decisions with \"Decision: open\"." >&2
            exit 2
          fi
        fi
        ;;
    esac
    ;;
  Bash)
    cmd=$(field_escaped command)
    case "$cmd" in
      *decisions/*)
        if in_research_folder && printf '%s' "$cmd" | grep -qE "accepted|watch|rejected"; then
          echo "Blocked: decision files may not be changed via the shell. Only a person sets a decision (decision gate)." >&2
          exit 2
        fi
        ;;
    esac
    ;;
esac

agent_id=$(field agent_id)
# No agent_id: the call comes from the main session.
[ -z "$agent_id" ] && exit 0

agent_type=$(field agent_type)

# Our own agents carry the plugin prefix.
agent=""
case "$agent_type" in
  customer-avatars:*) agent=${agent_type#customer-avatars:} ;;
esac

# Handing the final answer back to the caller is always allowed (Claude Code's
# SubagentHandback tool); without it no report of a restricted agent arrives.
case "$tool_name" in
  SubagentHandback) exit 0 ;;
esac

if [ "$agent" = "persona" ]; then
  deny "Blocked: the persona agent has no tool access. Answer only from the profile text in your prompt."
fi

# Shell-metacharacter scan of a JSON-escaped command (stdin). Prints the first
# offending character, or nothing. Quote-aware, like the shell: in single quotes
# everything is literal; in double quotes only ` and $ stay active; outside quotes
# none of ; & | < > ` $ ( ) or a newline may appear. So `&` in a quoted URL or `=>`
# in a quoted JavaScript argument pass, while a chain of commands never does.
shell_metachar() {
  awk '{
    raw = raw $0 "\n"
  } END {
    sub(/\n$/, "", raw)
    s = ""; n = length(raw)
    for (i = 1; i <= n; i++) {
      c = substr(raw, i, 1)
      if (c == "\\" && i < n) {
        i++; d = substr(raw, i, 1)
        if (d == "n" || d == "r") s = s "\001"
        else if (d == "t") s = s " "
        else if (d == "\"" || d == "\\" || d == "/") s = s d
        else s = s "\\" d
      } else s = s c
    }
    st = 0; n = length(s)
    for (i = 1; i <= n; i++) {
      c = substr(s, i, 1)
      if (st == 0) {
        if (c == "\\") { i++ }
        else if (c == "\047") st = 1
        else if (c == "\"") st = 2
        else if (c == ";" || c == "&" || c == "|" || c == "<" || c == ">" || c == "`" || c == "$" || c == "(" || c == ")") { print c " outside quotes"; exit }
        else if (c == "\001") { print "a newline outside quotes"; exit }
      } else if (st == 1) {
        if (c == "\047") st = 0
      } else {
        if (c == "\\") { i++ }
        else if (c == "\"") st = 0
        else if (c == "`" || c == "$") { print c " (not allowed even inside double quotes)"; exit }
      }
    }
    if (st != 0) print "an unterminated quote"
  }'
}

# Bash for the browser agents: a single playwright-cli command, nothing else.
check_playwright_command() {
  cmd=$(field_escaped command)
  bad=$(printf '%s' "$cmd" | shell_metachar)
  [ -z "$bad" ] || deny "Blocked: only a single playwright-cli command is allowed; found $bad. Put URLs and JavaScript that contain & ; | < > (e.g. =>) in quotes; no chaining, \$ or backticks."
  case "$cmd" in
    "playwright-cli "*) ;;
    *) deny "Blocked: $agent may only run playwright-cli commands." ;;
  esac
  case "$cmd" in
    *" run-code"*|*" install"*|*" state-save"*|*" state-load"*|*" route"*|*" unroute"*|*" pause-at"*|*" show"*|*" kill-all"*|*" delete-data"*|*" request"*|*" response-"*)
      deny "Blocked: this playwright-cli command is not allowed for $agent." ;;
  esac
  case "$cmd" in
    *".."*) deny "Blocked: paths with .. are not allowed." ;;
  esac
}

if [ "$agent" = "persona-tester" ]; then
  [ "$tool_name" = "Bash" ] || deny "Blocked: persona-tester may only use Bash with playwright-cli."
  check_playwright_command
  case "$cmd" in
    *"file:"*) deny "Blocked: persona-tester may not open local files in the browser." ;;
  esac
  # Uploads and drops only from demo/data/.
  case "$cmd" in
    *" upload "*|*" drop "*)
      rest=${cmd#* upload }; [ "$rest" = "$cmd" ] && rest=${cmd#* drop }
      for word in $rest; do
        case "$word" in
          --path=*) p=${word#--path=} ;;
          -*|e[0-9]*) continue ;;
          *) p=$word ;;
        esac
        p=${p#\\\"}; p=${p%\\\"}; p=${p#./}
        case "$p" in
          demo/data/*|*/demo/data/*) ;;
          *) deny "Blocked: persona-tester may only upload files from demo/data/." ;;
        esac
      done
      ;;
  esac
  # Screenshots and PDFs only into results/walkthroughs/.
  case "$cmd" in
    *" screenshot"*|*" pdf"*)
      case "$cmd" in
        *"--filename=results/walkthroughs/"*|*"--filename=./results/walkthroughs/"*|*"--filename=\\\"results/walkthroughs/"*|*"--filename="*"/results/walkthroughs/"*) ;;
        *) deny "Blocked: screenshots must be saved with --filename=results/walkthroughs/<run folder>/<name>.png" ;;
      esac
      ;;
  esac
  exit 0
fi

# persona-cli-tester: where is the research folder? The session does not have to
# stand in it (e.g. a repo root with the folder in docs/avatare, or a worktree session
# whose CLAUDE_PROJECT_DIR is another checkout), so the hook searches:
#  1. from the call's cwd upwards: each directory and its docs/avatare,
#  2. the same from CLAUDE_PROJECT_DIR.
# A folder counts only with a marked configuration.md (see in_research_folder) and
# only outside any demo/work/: the tester writes there, so a configuration.md it
# plants must never be taken for the research folder.
searched=""; rfolder=""
marked_folder() {
  case "$1/" in *"/demo/work/"*) return 1 ;; esac
  searched="$searched $1"
  [ -f "$1/configuration.md" ] && grep -q "customer-avatars research folder" "$1/configuration.md" 2>/dev/null
}
find_research_folder() {
  for start in "$(field cwd)" "${CLAUDE_PROJECT_DIR:-}"; do
    d=${start%/}
    while [ -n "$d" ]; do
      if marked_folder "$d"; then rfolder=$d; return 0; fi
      if marked_folder "$d/docs/avatare"; then rfolder=$d/docs/avatare; return 0; fi
      d=${d%/*}
    done
  done
  return 1
}

# The setting from the "Command line" section of demo/accounts.md,
# e.g. "- Programs: lz, neogateway" -> "lz neogateway". Text in parentheses is a
# note and is dropped first, commas inside it included (ISS-046):
# "- Allowed URLs: http://a:1 (x, y), http://b:2 (z)" -> "http://a:1 http://b:2".
cli_setting() {
  acc="$rfolder/demo/accounts.md"
  [ -f "$acc" ] || return 0
  sed -n '/^## Command line/,/^## /p' "$acc" | grep -i "^- $1:" | head -n 1 \
    | sed -e 's/^[^:]*:[[:space:]]*//' -e ':a' -e 's/([^()]*)//g' -e 'ta' -e 's/[[:space:]]*(.*$//' \
      -e 's/`//g; s/,/ /g; s/\[//g; s/\]//g'
}

# A path inside a work folder under demo/work/ (no ..). Relative paths are taken as they
# are; absolute ones must lie in the research folder's own demo/work/.
in_work() {
  case "$1" in
    *..*) return 1 ;;
    /*)
      # /var, /tmp and /etc are symlinks into /private on macOS: compare without it.
      p=${1#/private}; r=${rfolder#/private}
      case "$p" in "$r"/demo/work/?*) return 0 ;; esac; return 1 ;;
    demo/work/?*|./demo/work/?*) return 0 ;;
  esac
  return 1
}

# A URL that starts with one of the allowed base URLs (followed by /, ? or nothing).
url_allowed() {
  for base in $urls; do
    base=${base%/}
    case "$1" in
      "$base"|"$base"/*|"$base"\?*) return 0 ;;
    esac
  done
  return 1
}

unquote() {
  w=${1#\\\"}; w=${w%\\\"}; w=${w#\'}; w=${w%\'}
  printf '%s' "$w"
}

if [ "$agent" = "persona-cli-tester" ]; then
  find_research_folder || deny "Blocked: no customer-avatars research folder found (a configuration.md starting with \"<!-- customer-avatars research folder -->\", outside demo/work/). Searched:$searched. Start the session in the research folder or in a folder that contains it as docs/avatare."
  case "$tool_name" in
    Read|Write|Edit|MultiEdit)
      case "$(field file_path)" in
        */configuration.md|configuration.md|*/accounts.md|accounts.md)
          deny "Blocked: persona-cli-tester may not touch configuration.md or accounts.md (they define its own permissions)." ;;
      esac
      in_work "$(field file_path)" || deny "Blocked: persona-cli-tester may only read and write files in its work folder under demo/work/."
      exit 0 ;;
    Glob)
      pattern=$(field pattern)
      case "$pattern" in
        *..*|/*|~*) deny "Blocked: Glob only with a relative pattern inside your work folder (path = the work folder)." ;;
      esac
      in_work "$(field path)" || deny "Blocked: persona-cli-tester may only list files in its work folder under demo/work/ (give Glob path = the work folder)."
      exit 0 ;;
    Bash) ;;
    *) deny "Blocked: persona-cli-tester may only use Bash (the product's programs and curl) and Read/Write/Edit/Glob in demo/work/." ;;
  esac
  cmd=$(field_escaped command)
  # Judge a normalized copy: tabs and runs of blanks as one space, no blanks at the ends.
  cmd=$(printf '%s' "$cmd" | sed 's/\\t/ /g; s/[[:space:]][[:space:]]*/ /g; s/^ //; s/ $//')
  # Every message names the command (variable values hidden), so a block is never a riddle.
  shown=$(printf '%s' "$cmd" | sed -E 's/(^| )([A-Za-z_][A-Za-z0-9_]*)=[^ ]*/\1\2=…/g' | cut -c1-120)
  deny() {
    echo "$1 [your command: $shown]" >&2
    exit 2
  }
  programs=$(cli_setting Programs)
  urls=$(cli_setting "Allowed URLs")
  envs=$(cli_setting "Environment variables")
  [ -n "$programs$urls" ] || deny "Blocked: $rfolder/demo/accounts.md has no \"Command line\" section with Programs and Allowed URLs."
  case "$cmd" in
    *..*) deny "Blocked: paths with .. are not allowed." ;;
    *file:*) deny "Blocked: file: URLs are not allowed." ;;
  esac
  # Optional "cd <work folder> && " in front; the programs require it.
  rest=$cmd; dir=""
  case "$rest" in
    "cd "*)
      case "$rest" in
        "cd "*" && "*) ;;
        *) deny "Blocked: after cd <work folder> comes exactly \" && \" (a space on each side) and then the program, e.g. cd <work folder> && $(set -- $programs; echo "${1:-program}") …" ;;
      esac
      dir=${rest#cd }; dir=${dir%% && *}; rest=${rest#cd * && }
      dir=$(unquote "$dir")
      case "$dir" in *" "*) deny "Blocked: after cd comes one work folder path without spaces or options (no cd -- …); got \"$dir\"." ;; esac
      in_work "$dir" || deny "Blocked: cd only into your work folder under demo/work/ of the research folder ($rfolder/demo/work/…); \"$dir\" is not inside it."
      ;;
    *" && "*)
      deny "Blocked: && is only allowed directly after cd <work folder> – write the cd first and the variables after it: cd <work folder> && VAR=value <program> …" ;;
  esac
  case "$rest" in
    *"&&"*) deny "Blocked: only one \"cd <work folder> && program …\" per call; no second &&." ;;
    *";"*|*"&"*|*"|"*|*'`'*|*'$'*|*">"*|*"<"*|*'\n'*|*'\r'*)
      deny "Blocked: one command only (cd <work folder> && program …, or curl …): no ; & | \` \$ > < or newlines." ;;
  esac
  set -f
  # shellcheck disable=SC2086 # word splitting is intended
  set -- $rest
  set +f
  # Leading VAR=value only for the variables named in demo/accounts.md.
  while [ $# -gt 0 ]; do
    case "$1" in
      [A-Za-z_]*=*)
        name=${1%%=*}
        case "$name" in *[!A-Za-z0-9_]*) deny "Blocked: invalid variable name $name." ;; esac
        case " $envs " in
          *" $name "*) ;;
          *) deny "Blocked: persona-cli-tester may only set the environment variables named in demo/accounts.md ($envs); $name is not one of them." ;;
        esac
        val=${1#*=}
        case "$val" in
          \\\"*|\'*) deny "Blocked: write the value of $name without quotes or spaces (the demo values need neither)." ;;
        esac
        shift ;;
      *) break ;;
    esac
  done
  prog=${1:-}
  [ $# -gt 0 ] && shift
  if [ "$prog" = "curl" ]; then
    for word in "$@"; do
      w=$(unquote "$word")
      case "$w" in
        --output*|--remote-name*|--remote-header-name|--upload-file*|--config*|--proxy*|--preproxy*|--unix-socket*|--abstract-unix-socket*|--cookie*|--dump-header*|--trace*|--libcurl*|--stderr*|--write-out*|--create-dirs|--output-dir*|--netrc*|--etag-*|--hsts*|--alt-svc*|--key*|--cert*|--cacert*|--capath*|--location*)
          deny "Blocked: curl option $w is not allowed for persona-cli-tester (no files, proxies, cookies or redirects)." ;;
        --*) ;;
        -*[oOTKxcbDwJEnL@]*)
          deny "Blocked: curl option $w is not allowed for persona-cli-tester (no -o -O -T -K -x -c -b -D -w -J -E -n -L or @file)." ;;
        @*|*=@*) deny "Blocked: curl may not read local files (@file)." ;;
      esac
      if printf '%s' "$w" | grep -qE '^[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+(:[0-9]+)?(/|$)|^[A-Za-z0-9.-]+:[0-9]+(/|$)'; then
        deny "Blocked: give curl the full URL (http:// or https://) of an allowed address."
      fi
    done
    printf '%s' "$rest" | grep -qE '[A-Za-z][A-Za-z0-9+.-]*://' || deny "Blocked: curl needs the full URL of an allowed address."
  else
    case " $programs " in
      *" $prog "*) ;;
      *) deny "Blocked: persona-cli-tester may only run: $programs curl; \"$prog\" is neither." ;;
    esac
    [ -n "$dir" ] || deny "Blocked: $prog must be the first thing after \"cd <your work folder under demo/work/> && \" (variables after the &&), and the call must start with cd – the call started with \"${cmd%% *}\"."
  fi
  for word in "$@"; do
    w=$(unquote "$word")
    case "$w" in
      /*|~*|*=/*|*=~*) deny "Blocked: no absolute paths; work with relative paths in your work folder." ;;
    esac
  done
  for u in $(printf '%s' "$rest" | grep -oE "[A-Za-z][A-Za-z0-9+.-]*://[^ \"'\\\\]*"); do
    url_allowed "$u" || deny "Blocked: $u is not one of the allowed URLs in demo/accounts.md ($urls)."
  done
  exit 0
fi

if [ "$agent" = "demo-data-generator" ] && [ "$tool_name" = "Bash" ]; then
  check_playwright_command
  case "$cmd" in
    *"file:"*)
      case "$cmd" in
        *"/demo/data/"*) ;;
        *) deny "Blocked: demo-data-generator may only open local files from demo/data/." ;;
      esac
      ;;
  esac
  exit 0
fi

case "$tool_name" in
  Write|Edit|MultiEdit|NotebookEdit)
    path=$(field file_path)
    [ -z "$path" ] && path=$(field notebook_path)
    if [ "$agent" = "demo-data-generator" ]; then
      case "$path" in
        demo/data/*|*/demo/data/*) ;;
        *) deny "Blocked: demo-data-generator may only write into demo/data/." ;;
      esac
    fi
    case "$path" in
      personas/*|*/personas/*)
        # Only inside a research folder (other projects are left alone).
        if in_research_folder; then
          if [ "$agent" != "persona-bootstrapper" ]; then
            deny "Blocked: ${agent:-$agent_type} may not write to personas/. Profiles change only through /customer-avatars:apply-decision (principle 2)."
          fi
        fi
        ;;
    esac
    ;;
esac

exit 0
