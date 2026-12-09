#!/bin/sh
set -eu
python -m venv .venv
. .venv/bin/activate
pip install -e .
echo installed tool-enshrouded-2026
# ps48-8add
