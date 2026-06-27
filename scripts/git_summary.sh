#!/usr/bin/env bash

REPO_PATH="${1:-.}"

if [ ! -d "$REPO_PATH/.git" ]; then
    echo "Error: '$REPO_PATH' is not a valid Git repository."
    exit 1
fi

cd "$REPO_PATH" || exit 1

echo "Git Repo Summary"
echo "Current Branch: $(git branch --show-current)"
echo "Last 5 Commit Messages:"
git log --oneline -5

UNCOMMITTED_COUNT=$(git status --short | wc -l)
echo "Number of uncommitted changes: $UNCOMMITTED_COUNT"

echo "Done."