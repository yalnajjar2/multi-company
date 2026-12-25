#!/usr/bin/env bash
set -euo pipefail

if [ -f "./base_multi_company/__manifest__.py" ]; then
  echo "Using repository in current directory: $(pwd)"
  git fetch origin 19.0
  git checkout 19.0
  git pull --ff-only origin 19.0
elif [ -f "/workspaces/multi-company/base_multi_company/__manifest__.py" ]; then
  echo "Using repository in /workspaces/multi-company"
  cd /workspaces/multi-company
  git fetch origin 19.0
  git checkout 19.0
  git pull --ff-only origin 19.0
else
  if [ -d /workspaces ] && [ -w /workspaces ]; then
    TARGET_DIR="/workspaces/multi-company"
  else
    TARGET_DIR="$HOME/multi-company"
  fi
  if [ ! -f "$TARGET_DIR/base_multi_company/__manifest__.py" ]; then
    echo "Cloning yalnajjar2/multi-company (branch 19.0) into ${TARGET_DIR}..."
    git clone -b 19.0 https://github.com/yalnajjar2/multi-company.git "$TARGET_DIR"
  fi
  cd "$TARGET_DIR"
  git fetch origin 19.0
  git checkout 19.0
  git pull --ff-only origin 19.0
fi

bash .devcontainer/start-odoo.sh
