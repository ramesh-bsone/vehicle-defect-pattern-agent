#!/usr/bin/env bash
# One-command setup: installs NanoClaw (official repo) + this skill pack.
#
# Usage:
#   bash bootstrap.sh                 # installs NanoClaw to ~/nanoclaw-v2
#   bash bootstrap.sh /custom/path    # or choose where NanoClaw lives
#
# Works on macOS and Linux. On Windows, run inside a WSL2 shell.
set -euo pipefail

NANOCLAW_DIR="${1:-$HOME/nanoclaw-v2}"
NANOCLAW_REPO="https://github.com/nanocoai/nanoclaw.git"
PACK_DIR="$(cd "$(dirname "$0")" && pwd)"

say()  { printf "\n\033[1;32m==>\033[0m %s\n" "$*"; }
fail() { printf "\n\033[1;31mERROR:\033[0m %s\n" "$*"; exit 1; }

# ---------------------------------------------------------------- preflight
say "Checking prerequisites..."

command -v git >/dev/null 2>&1 || fail "git is not installed.
  macOS:  xcode-select --install   (or: brew install git)
  Linux:  sudo apt-get install git"

command -v docker >/dev/null 2>&1 || fail "Docker is not installed.
  macOS/Windows: install Docker Desktop  -> https://www.docker.com/products/docker-desktop/
  Linux:         install Docker Engine   -> https://docs.docker.com/engine/install/"

docker info >/dev/null 2>&1 || fail "Docker is installed but not running.
  Start Docker Desktop (or 'sudo systemctl start docker' on Linux) and re-run."

if grep -qi microsoft /proc/version 2>/dev/null; then
  say "WSL2 detected — make sure Docker Desktop has WSL integration enabled for this distro."
fi

# --------------------------------------------------- step 1: get NanoClaw
if [ -d "$NANOCLAW_DIR/.git" ]; then
  say "NanoClaw already present at $NANOCLAW_DIR — pulling latest..."
  git -C "$NANOCLAW_DIR" pull --ff-only || say "Could not fast-forward; continuing with existing checkout."
else
  say "Cloning NanoClaw (official repo) into $NANOCLAW_DIR..."
  git clone "$NANOCLAW_REPO" "$NANOCLAW_DIR"
fi

# ------------------------------------------- step 2: run NanoClaw's wizard
# NanoClaw's own installer is interactive: it installs Node/pnpm if missing,
# registers your Anthropic credentials, builds the agent container, and
# connects your first messaging channel (pick Telegram when asked — the
# defect-watch skill assumes a chat channel exists).
say "Handing off to NanoClaw's setup wizard (interactive)..."
say "TIP: choose Telegram when asked to pick a channel."
( cd "$NANOCLAW_DIR" && bash nanoclaw.sh )

# --------------------------------------------- step 3: install this pack
say "Installing the NHTSA Defect Watch skills..."
bash "$PACK_DIR/install.sh" "$NANOCLAW_DIR"

# ----------------------------------------------------------------- done
say "All set! Try messaging your agent:"
echo '    @Andy run the emerging issues briefing for Honda CR-V 2023'
echo '    @Andy start the defect watch for Honda CR-V 2023, daily at 8am'
echo
echo "If the skills aren't picked up, use the paste-in-chat fallback:"
echo "    $PACK_DIR/prompts/teach-the-agent.md"
