#!/usr/bin/env nix-shell
#! nix-shell -i bash --pure
#! nix-shell -p bash python314
#! nix-shell -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/nixos-25.11.tar.gz

set -euo pipefail

VENV_DIR=".venv"

if [ ! -d "$VENV_DIR" ]; then
    python -m venv "$VENV_DIR"
fi
source "$VENV_DIR/bin/activate"
pip install -r requirements.txt

uvicorn main:app --host 127.0.0.1 --port 8000
