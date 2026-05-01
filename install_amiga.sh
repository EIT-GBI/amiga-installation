#!/usr/bin/env bash
set -euo pipefail

# ── install uv if not present ────────────────────────────────────────────────
if ! command -v uv &>/dev/null; then
    echo "Installing uv..."
    curl -LsSf https://astral.sh/uv/install.sh | sh
    # add uv to PATH for the rest of this script
    export PATH="$HOME/.local/bin:$PATH"
fi

echo "uv $(uv --version)"

# ── move to repo root (where pyproject.toml + uv.lock live) ─────────────────
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# ── create .venv with Python 3.12 and install exact locked versions ──────────
echo "Creating .venv and installing packages (this may take a few minutes)..."
uv sync --frozen --python 3.12

echo ""
echo "Done!  To activate:"
echo "  source .venv/bin/activate"
echo ""
echo "Or run amiga directly without activating:"
echo "  uv run amiga --help"
