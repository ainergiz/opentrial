#!/usr/bin/env bash
set -euo pipefail

# Strip non-interactive early-return guard from ~/.bashrc so non-interactive
# shells sourcing ~/.bashrc via BASH_ENV pick up PATH updates.
touch "$HOME/.bashrc"
sed -i '/case \$- in/,/esac/d' "$HOME/.bashrc" 2>/dev/null || true

# Ensure uv is available.
export PATH="$HOME/.local/bin:$PATH"
if ! command -v uv >/dev/null 2>&1; then
  curl -LsSf https://astral.sh/uv/install.sh | sh
fi

# Install DuckDB CLI idempotently into ~/.duckdb/cli/latest.
if [ ! -x "$HOME/.duckdb/cli/latest/duckdb" ] || ! "$HOME/.duckdb/cli/latest/duckdb" -batch -c "SELECT 1" >/dev/null 2>&1; then
  curl -fsSL https://install.duckdb.org | sh
fi

# Create/update a persistent Python 3.12 virtual environment with the data & agent stack.
mkdir -p "$HOME/.venvs"
uv venv --allow-existing --python 3.12 "$HOME/.venvs/opentrial"
uv pip install --python "$HOME/.venvs/opentrial/bin/python" --no-progress \
  duckdb \
  polars \
  pyarrow \
  httpx \
  pydantic \
  pytest \
  ruff

# Persist tool paths in ~/.bashrc idempotently.
PATH_LINE='export PATH="$HOME/.venvs/opentrial/bin:$HOME/.duckdb/cli/latest:$HOME/.local/bin:$PATH"'
grep -qxF "$PATH_LINE" "$HOME/.bashrc" || echo "$PATH_LINE" >> "$HOME/.bashrc"
