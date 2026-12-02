#!/usr/bin/env bash

set -e

echo "=== Git Cleanup Script ==="
echo "This will:"
echo "  • Remove reflog entries older than 10 days"
echo "  • Prune unreachable commits older than 10 days"
echo "  • Delete local branches already merged"
echo "  • Delete remote merged branches (safe)"
echo
read -p "Continue? (y/N) " ans

if [[ "$ans" != "y" && "$ans" != "Y" ]]; then
    echo "Aborted."
    exit 1
fi

echo
echo "Step 1: Expire old reflog entries..."
git reflog expire --expire=10.days.ago --expire-unreachable=10.days.ago --all

echo
echo "Step 2: Garbage-collect unreachable commits..."
git gc --prune=10.days.ago --aggressive

echo
echo "Step 3: Deleting local branches already merged into main/master..."

# Auto-detect main branch name
if git show-ref --verify --quiet refs/heads/main; then
    MAIN=main
else
    MAIN=master
fi

echo "Detected main branch: $MAIN"

echo
MERGED_LOCAL=$(git branch --merged "$MAIN" | grep -v "$MAIN" || true)

if [[ -z "$MERGED_LOCAL" ]]; then
    echo "No merged local branches to delete."
else
    echo "Merged local branches:"
    echo "$MERGED_LOCAL"
    read -p "Delete them? (y/N) " del_local
    if [[ "$del_local" == "y" || "$del_local" == "Y" ]]; then
        echo "$MERGED_LOCAL" | xargs git branch -d
    else
        echo "Skipping local branch deletion."
    fi
fi

echo
echo "Step 4: Cleaning remote merged branches (safe)..."

REMOTE_MERGED=$(git branch -r --merged "$MAIN" | grep -v "$MAIN" | sed 's/origin\///' || true)

if [[ -z "$REMOTE_MERGED" ]]; then
    echo "No merged remote branches to delete."
else
    echo "Merged remote branches:"
    echo "$REMOTE_MERGED"
    read -p "Delete remote branches? (y/N) " del_remote
    if [[ "$del_remote" == "y" || "$del_remote" == "Y" ]]; then
        echo "$REMOTE_MERGED" | while read br; do
            git push origin --delete "$br"
        done
    else
        echo "Skipping remote branch deletion."
    fi
fi

echo
echo "=== Cleanup complete! ==="
