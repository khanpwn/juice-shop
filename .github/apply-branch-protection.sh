#!/usr/bin/env bash
# Preventive control (Part 1, task 5): protect the master branch.
# - No direct merges: every change needs a pull request + 1 approval.
# - All 4 security jobs must pass before the merge button unlocks.
# - No force-push, no branch deletion.
# enforce_admins=false is a solo-repo trade-off (owner can't approve own PR).
# A real 15-developer team should set it to true.
# Usage: bash .github/apply-branch-protection.sh [owner/repo]
set -euo pipefail
REPO="${1:-khanpwn/juice-shop}"
gh api -X PUT "repos/${REPO}/branches/master/protection" \
  -H "Accept: application/vnd.github+json" \
  --input "$(dirname "$0")/branch-protection.json"
