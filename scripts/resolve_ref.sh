#!/bin/bash
# The full PmagPy commit to build, on standard output: the tag or commit asked for,
# else the one in PMAGPY_REF.
# Usage: resolve_ref.sh [tag-or-commit]     (needs gh, with GH_TOKEN set on GitHub)
set -euo pipefail
ref="${1:-}"
if [ -z "$ref" ]; then
  ref=$(tr -d '[:space:]' < PMAGPY_REF)
fi
commit=$(gh api "repos/PmagPy/PmagPy/commits/$ref" --jq .sha)
if ! echo "$commit" | grep -Eq '^[0-9a-f]{40}$'; then
  echo "no PmagPy commit for '$ref'" >&2
  exit 1
fi
echo "$commit"
