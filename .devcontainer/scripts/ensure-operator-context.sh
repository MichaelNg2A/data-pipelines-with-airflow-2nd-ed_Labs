#!/bin/sh
set -eu

target=/workspaces/Operator_Context
repo=https://github.com/MichaelNg2A/Operator_Context.git
export GIT_TERMINAL_PROMPT=0

if [ -e "$target" ] || [ -L "$target" ]; then
    if [ "$(git -C "$target" remote get-url origin 2>/dev/null || true)" != "$repo" ]; then
        echo "Check the existing checkout at $target. Expected origin $repo. Leaving it untouched." >&2
        exit 0
    fi
elif ! git clone "$repo" "$target"; then
    echo "Operator_Context unavailable. Check Codespaces permissions and retry on next start." >&2
    exit 0
fi

if [ ! -r "$target/AGENTS.md" ]; then
    echo "Missing or unreadable $target/AGENTS.md. Check the private checkout." >&2
fi
