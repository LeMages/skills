#!/usr/bin/env bash
# Checks the branch name, its commits and the pull request text against my Git rules.
# Usage: check.sh "<title>" <description-file>
set -u

if [ $# -ne 2 ] || [ ! -f "$2" ]; then
  echo 'Usage: check.sh "<title>" <description-file>' >&2
  exit 2
fi

title=$1
body=$(cat "$2")
base=origin/dev
types='feat|fix|perf|refactor|docs|test|build|ci|chore'
errors=0

fail() {
  echo "ERROR: $1"
  errors=$((errors + 1))
}

check_header() { # label, header
  [[ $2 =~ ^($types)(\([a-z0-9._/-]+\))?!?:\ [^A-Z\ ].*[^.]$ ]] ||
    fail "$1 does not follow '<type>(<scope>): <subject>': $2"
  [ "${#2}" -le 72 ] || fail "$1 is longer than 72 characters: $2"
}

check_text() { # label, text
  local text
  text=$(printf '%s' "$2" | sed -E 's/CLAUDE(\.local)?\.md//g; s/\.claude(-plugin)?//g')
  if printf '%s' "$text" | grep -qiE 'claude|anthropic|co-authored-by|generated (with|by) .*ai'; then
    fail "$1 mentions Claude, an AI or a co-author"
  fi
  # UTF-8 byte ranges of emojis and pictograms, then codes such as :bug:
  if printf '%s' "$text" | LC_ALL=C grep -qE $'\xF0\x9F|\xE2[\x98-\x9E]|\xE2\xAD|\xEF\xB8\x8F' ||
    printf '%s' "$text" | grep -qE '(^|[[:space:]]):[a-z_]+:([[:space:]]|$)'; then
    fail "$1 contains an emoji"
  fi
}

check_breaking() { # label, header, full text
  if [[ $2 =~ ^[^:]*!: ]] && ! printf '%s' "$3" | grep -q '^BREAKING CHANGE: '; then
    fail "$1 uses '!' without a 'BREAKING CHANGE: ' footer"
  fi
}

check_test_section() { # description
  local last section
  last=$(printf '%s\n' "$1" | grep -E '^## ' | tail -n 1 | tr -d '\r')
  if [ "$last" != "## Test" ]; then
    fail "the last section of the description is not '## Test'"
    return
  fi
  section=$(printf '%s\n' "$1" | sed -n '/^## Test[[:space:]]*$/,$p')
  printf '%s\n' "$section" | grep -qE '^- \[[ xX]\] .+' ||
    fail "the 'Test' section has no checkbox"
}

git rev-parse --verify --quiet "$base" >/dev/null || {
  echo "ERROR: $base not found. Run 'git fetch origin' first." >&2
  exit 2
}

branch=$(git branch --show-current)
[[ $branch =~ ^($types)/[a-z0-9]+([.-][a-z0-9]+)*$ ]] ||
  fail "branch name does not follow '<type>/<short-description>': $branch"
check_text "branch name" "$branch"

[ -z "$(git status --porcelain)" ] || fail "the working tree has uncommitted changes"

commits=$(git rev-list --reverse "$base..HEAD")
[ -n "$commits" ] || fail "no commit to propose on top of $base"
for commit in $commits; do
  label="commit $(git rev-parse --short "$commit")"
  header=$(git log -1 --format=%s "$commit")
  message=$(git log -1 --format=%B "$commit")
  check_header "$label" "$header"
  check_text "$label" "$message"
  check_breaking "$label" "$header" "$message"
done

check_header "title" "$title"
check_text "title" "$title"
check_text "description" "$body"
check_breaking "title" "$title" "$body"
check_test_section "$body"

git merge-base --is-ancestor "$base" HEAD ||
  echo "WARNING: $base has commits that are not in this branch"

if [ "$errors" -gt 0 ]; then
  echo "$errors error(s) found"
  exit 1
fi
echo "All checks passed"
