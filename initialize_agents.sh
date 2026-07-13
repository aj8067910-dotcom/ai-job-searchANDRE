#!/usr/bin/env bash
#
# initialize_agents.sh — bootstrap the job-portal search CLIs.
#
# Installs the Bun dependencies for every portal-search skill under
# .agents/skills/*/cli so the /scrape workflow and the individual portal
# tools are ready to run. Safe to re-run: `bun install` is idempotent.
#
# Usage:
#   ./initialize_agents.sh
#
# Requires: bun (https://bun.sh). See SETUP.md for installation.

set -euo pipefail

# Always operate relative to the repository root (this script's directory),
# so it works regardless of the caller's current working directory.
REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$REPO_ROOT"

if ! command -v bun >/dev/null 2>&1; then
  echo "error: 'bun' is not installed or not on PATH." >&2
  echo "Install it from https://bun.sh (see SETUP.md), then re-run this script." >&2
  exit 1
fi

echo "Using $(bun --version | sed 's/^/bun /') at $(command -v bun)"
echo "Repository root: $REPO_ROOT"
echo

SKILLS_DIR="$REPO_ROOT/.agents/skills"

if [ ! -d "$SKILLS_DIR" ]; then
  echo "error: expected skills directory not found: $SKILLS_DIR" >&2
  exit 1
fi

installed=0
skipped=0
failed=0

# Discover every skill that ships a CLI with a package.json, so newly added
# portals (e.g. via /add-portal) are picked up without editing this script.
for cli_dir in "$SKILLS_DIR"/*/cli; do
  [ -d "$cli_dir" ] || continue

  skill_name="$(basename "$(dirname "$cli_dir")")"

  if [ ! -f "$cli_dir/package.json" ]; then
    echo "• $skill_name: no package.json, skipping"
    skipped=$((skipped + 1))
    continue
  fi

  echo "• $skill_name: installing dependencies…"
  if (cd "$cli_dir" && bun install); then
    installed=$((installed + 1))
  else
    echo "  ✗ $skill_name: bun install failed" >&2
    failed=$((failed + 1))
  fi
  echo
done

echo "Done. Installed: $installed  Skipped: $skipped  Failed: $failed"

if [ "$failed" -gt 0 ]; then
  exit 1
fi
