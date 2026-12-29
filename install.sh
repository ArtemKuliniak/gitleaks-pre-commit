#!/bin/sh
# Run inside your git repository:
# curl -sSfL https://raw.githubusercontent.com/ArtemKuliniak/gitleaks-pre-commit/main/install.sh | sh
set -e

URL="${HOOK_URL:-https://raw.githubusercontent.com/ArtemKuliniak/gitleaks-pre-commit/main/pre-commit}"

HOOKS=$(git rev-parse --git-path hooks)
mkdir -p "$HOOKS"

# Keep the existing hook, if any
if [ -f "$HOOKS/pre-commit" ]; then
    cp "$HOOKS/pre-commit" "$HOOKS/pre-commit.backup"
fi

curl -sSfL "$URL" -o "$HOOKS/pre-commit"
chmod +x "$HOOKS/pre-commit"
git config hooks.gitleaks.enable true

echo "gitleaks pre-commit hook installed and enabled."
