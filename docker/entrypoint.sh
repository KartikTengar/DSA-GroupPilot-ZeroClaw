#!/bin/sh
set -eu
umask 077

: "${HOME:=/zeroclaw-data}"
export HOME
ZEROCLAW_HOME="$HOME/.zeroclaw"
WORKSPACE="$ZEROCLAW_HOME/agents/primary/workspace"
SKILLS_DIR="$WORKSPACE/skills"
CONFIG_FILE="$ZEROCLAW_HOME/config.toml"

mkdir -p "$SKILLS_DIR"
if [ ! -f "$CONFIG_FILE" ]; then
  cp /opt/zeroclaw-seed/config.toml "$CONFIG_FILE"
  chmod 0600 "$CONFIG_FILE"
fi

for skill in /opt/zeroclaw-seed/skills/*; do
  [ -d "$skill" ] || continue
  name="$(basename "$skill")"
  destination="$SKILLS_DIR/$name"
  if [ ! -e "$destination/SKILL.md" ]; then
    mkdir -p "$destination"
    cp "$skill/SKILL.md" "$destination/SKILL.md"
    chmod 0644 "$destination/SKILL.md"
  fi
done

if [ -z "${ZEROCLAW_providers__models__custom__nvidia__api_key:-}" ]; then
  echo "Missing NVIDIA key: set ZEROCLAW_providers__models__custom__nvidia__api_key in Render environment." >&2
  exit 1
fi

exec /usr/local/bin/zeroclaw daemon
