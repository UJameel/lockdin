#!/bin/bash
# Lockdin — Install skills to ~/.claude/skills/

set -e

# ─────────────────────────────────────────────
#  ASCII Banner
# ─────────────────────────────────────────────
cat << 'BANNER'

██╗      ██████╗  ██████╗██╗  ██╗███████╗██████╗     ██╗███╗   ██╗
██║     ██╔═══██╗██╔════╝██║ ██╔╝██╔════╝██╔══██╗    ██║████╗  ██║
██║     ██║   ██║██║     █████╔╝ █████╗  ██║  ██║    ██║██╔██╗ ██║
██║     ██║   ██║██║     ██╔═██╗ ██╔══╝  ██║  ██║    ██║██║╚██╗██║
███████╗╚██████╔╝╚██████╗██║  ██╗███████╗██████╔╝    ██║██║ ╚████║
╚══════╝ ╚═════╝  ╚═════╝╚═╝  ╚═╝╚══════╝╚═════╝     ╚═╝╚═╝  ╚═══╝

         The hackathon operating system. Lock in. Ship. Win.
         ─────────────────────────────────────────────────────

BANNER

# ─────────────────────────────────────────────
#  Install
# ─────────────────────────────────────────────

SKILLS_DIR="$HOME/.claude/skills"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SOURCE="$SCRIPT_DIR/skills"

if [ ! -d "$SOURCE" ]; then
  echo "Error: skills/ directory not found. Run this from the lockdin repo root."
  exit 1
fi

mkdir -p "$SKILLS_DIR"

count=0
for skill in "$SOURCE"/*/; do
  name=$(basename "$skill")
  cp -r "$skill" "$SKILLS_DIR/$name"
  count=$((count + 1))
done

echo "  ✓ Installed $count Lockdin skills → $SKILLS_DIR"
echo ""
echo "  Next steps:"
echo "    1. Copy the vault template:"
echo "       cp -r $(basename "$SCRIPT_DIR")/vault-template ~/my-hackathon-vault"
echo ""
echo "    2. Open it in Obsidian"
echo ""
echo "    3. Start the engine in Claude Code:"
echo "       /lockdin-engine"
echo ""
echo "  ─────────────────────────────────────────────────────"
echo "  Two hackathons. Two wins. You're next."
echo ""
