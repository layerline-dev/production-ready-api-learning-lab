#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

SETUP_ONLY=0
if [[ "${1:-}" == "--setup-only" ]]; then
  SETUP_ONLY=1
fi

MIN_PYTHON_MAJOR=3
MIN_PYTHON_MINOR=10

find_python() {
  if command -v python3.13 >/dev/null 2>&1; then
    echo "python3.13"
    return 0
  fi

  if command -v python3 >/dev/null 2>&1; then
    if python3 -c "import sys; raise SystemExit(0 if sys.version_info >= (${MIN_PYTHON_MAJOR}, ${MIN_PYTHON_MINOR}) else 1)"; then
      echo "python3"
      return 0
    fi
  fi

  if command -v python >/dev/null 2>&1; then
    if python -c "import sys; raise SystemExit(0 if sys.version_info >= (${MIN_PYTHON_MAJOR}, ${MIN_PYTHON_MINOR}) else 1)"; then
      echo "python"
      return 0
    fi
  fi

  return 1
}

if ! PYTHON_BIN="$(find_python)"; then
  echo "Error: Python ${MIN_PYTHON_MAJOR}.${MIN_PYTHON_MINOR}+ is required."
  echo "Install Python ${MIN_PYTHON_MAJOR}.${MIN_PYTHON_MINOR}+ and run this script again."
  exit 1
fi

echo "Using interpreter: $PYTHON_BIN"

if [[ ! -x .venv/bin/python ]]; then
  "$PYTHON_BIN" -m venv .venv
fi

if ! .venv/bin/python -c "import sys; raise SystemExit(0 if sys.version_info >= (${MIN_PYTHON_MAJOR}, ${MIN_PYTHON_MINOR}) else 1)"; then
  echo "Existing .venv is not Python ${MIN_PYTHON_MAJOR}.${MIN_PYTHON_MINOR}+. Recreating..."
  rm -rf .venv
  "$PYTHON_BIN" -m venv .venv
fi

# shellcheck source=/dev/null
source .venv/bin/activate

python -m pip install --upgrade pip
python -m pip install -r requirements.txt

if [[ ! -f .env && -f .env.example ]]; then
  cp .env.example .env
fi

if [[ "$SETUP_ONLY" -eq 1 ]]; then
  echo "Setup complete."
  exit 0
fi

exec python -m uvicorn app.main:app --reload --port "${PORT:-8000}"
