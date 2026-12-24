#!/usr/bin/env bash
# Learn NumPy in 7 Days - student setup.
# Run once after cloning:   bash setup.sh
# Safe to run again at any time.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")"

echo "== 1/3 Checking Python =="
if ! command -v python3 >/dev/null 2>&1; then
  echo "ERROR: python3 was not found. Install Python 3.10 or newer and try again."
  exit 1
fi
if ! python3 -c "import sys; sys.exit(0 if sys.version_info >= (3, 10) else 1)"; then
  echo "ERROR: Python 3.10 or newer is required. You have: $(python3 --version)"
  exit 1
fi
if ! python3 -c "import venv, ensurepip" >/dev/null 2>&1; then
  echo "ERROR: the Python venv package is missing."
  echo "On Ubuntu/WSL run:  sudo apt install -y python3-venv"
  exit 1
fi
echo "Found $(python3 --version)"

echo "== 2/3 Creating the virtual environment (.venv) =="
if [ ! -d .venv ]; then
  python3 -m venv .venv
  echo "Created .venv"
else
  echo ".venv already exists, reusing it"
fi
# shellcheck disable=SC1091
source .venv/bin/activate
pip install --quiet --upgrade pip
pip install --quiet -r requirements.txt

echo "== 3/3 Checking the install =="
python -c "import numpy, pytest; print(f'NumPy {numpy.__version__} and pytest {pytest.__version__} are ready')"

echo
echo "Setup complete. Every time you open a new terminal, run this first:"
echo
echo "    source .venv/bin/activate"
echo
echo "Then run the NumPy speed check:  python speed_demo.py"
echo "and continue with Module 00, Lecture 03 (your first test)."
echo "A cheatsheet for every lecture is in the cheatsheets folder (start with cheatsheets/README.md)."
