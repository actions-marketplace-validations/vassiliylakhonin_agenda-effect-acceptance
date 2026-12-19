#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname -- "${BASH_SOURCE[0]}")/.."
out=$(mktemp)
trap 'rm -f "$out"' EXIT
AGENDA_EXPECTATION=examples/expected.json AGENDA_OBSERVATION=examples/observed.json GITHUB_OUTPUT="$out" bash run.sh
grep -q '^result=.*"outcome": "one_effect_matches_supplied_expectation"' "$out"
rc=0
AGENDA_EXPECTATION=examples/expected.json AGENDA_OBSERVATION=examples/duplicate.json GITHUB_OUTPUT="$out" bash run.sh || rc=$?
test "$rc" = 1
grep -q '^result=.*"findings": \["duplicate_effect"\].*"outcome": "review_required"' "$out"
