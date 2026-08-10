#!/usr/bin/env bash
# Install the NHTSA Defect Watch skill pack into a NanoClaw checkout.
# Usage: bash install.sh /path/to/nanoclaw-v2
set -euo pipefail

NANOCLAW_DIR="${1:-}"
if [ -z "$NANOCLAW_DIR" ] || [ ! -d "$NANOCLAW_DIR" ]; then
  echo "Usage: bash install.sh /path/to/nanoclaw-v2"
  echo "       (the folder where you cloned https://github.com/nanocoai/nanoclaw)"
  exit 1
fi

# NanoClaw keeps skills alongside the agent workspace; fall back to a
# top-level skills/ dir if the layout differs — the agent finds either.
DEST="$NANOCLAW_DIR/skills"
mkdir -p "$DEST"

cp -r "$(dirname "$0")/skills/nhtsa-emerging-issues" "$DEST/"
cp -r "$(dirname "$0")/skills/nhtsa-defect-watch"   "$DEST/"

echo "✔ Installed skills to $DEST:"
echo "    - nhtsa-emerging-issues"
echo "    - nhtsa-defect-watch"
echo
echo "Next steps:"
echo "  1. Restart your NanoClaw agent (or just message it)."
echo "  2. Smoke test:  @Andy run the emerging issues briefing for Honda CR-V 2023"
echo "  3. Start watch: @Andy start the defect watch for Honda CR-V 2023, daily at 8am"
echo
echo "If the agent doesn't pick the skills up automatically, use the"
echo "paste-in-chat method in prompts/teach-the-agent.md instead."
