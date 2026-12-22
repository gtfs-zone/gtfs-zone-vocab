#!/bin/sh
# TS and Python checks plus the snapshot diff; run by the pre-commit hook and CI.
set -e
# The reusable python-check workflow installs pnpm but no node modules.
if [ -n "${CI:-}" ]; then
  pnpm install --frozen-lockfile
  uv sync --locked
fi
pnpm check
uv run ruff check .
uv run ruff format --check .
uv run pytest -q
