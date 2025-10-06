#!/usr/bin/env bash
set -euo pipefail
dotnet tool install -g dafny --version 4.*
if ! grep -q '.dotnet/tools' /home/vscode/.bashrc; then
  echo 'export PATH="$PATH:/home/vscode/.dotnet/tools"' >> /home/vscode/.bashrc
fi
echo "=== Versions ==="
dafny --version
z3 --version || true
cvc5 --version || true
