#!/bin/bash

# setup_worktree.sh - Create a git worktree for parallel development
# Usage: ./setup_worktree.sh <type> <issue-number> <description>

set -e

TYPE="$1"
ISSUE_NUM="$2"
DESCRIPTION="$3"

if [ -z "$TYPE" ] || [ -z "$ISSUE_NUM" ]; then
    echo "Usage: $0 <type> <issue-number> <description>"
    echo ""
    echo "Types: feat, fix, docs, refactor, test, chore, perf"
    echo ""
    echo "Examples:"
    echo "  $0 feat 123 dark-mode"
    echo "  $0 fix 45 login-error"
    echo ""
    exit 1
fi

# Validate type
VALID_TYPES="feat fix docs refactor test chore perf"
if ! echo "$VALID_TYPES" | grep -qw "$TYPE"; then
    echo "Error: Invalid type '$TYPE'"
    echo "Valid types: $VALID_TYPES"
    exit 1
fi

# Get repo root
REPO_ROOT=$(git rev-parse --show-toplevel)
REPO_NAME=$(basename "$REPO_ROOT")

# Generate branch name
if [ -n "$DESCRIPTION" ]; then
    BRANCH_NAME="$TYPE/$ISSUE_NUM-$DESCRIPTION"
else
    # Fetch description from GitHub issue if available
    if command -v gh &> /dev/null; then
        echo "Fetching issue details from GitHub..."
        ISSUE_TITLE=$(gh issue view "$ISSUE_NUM" --json title -q .title 2>/dev/null || echo "")
        if [ -n "$ISSUE_TITLE" ]; then
            # Convert to kebab-case
            DESCRIPTION=$(echo "$ISSUE_TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/--*/-/g' | cut -c1-50)
            BRANCH_NAME="$TYPE/$ISSUE_NUM-$DESCRIPTION"
        else
            BRANCH_NAME="$TYPE/$ISSUE_NUM"
        fi
    else
        BRANCH_NAME="$TYPE/$ISSUE_NUM"
    fi
fi

# Worktree path
WORKTREE_PATH="$REPO_ROOT/$TYPE-$ISSUE_NUM"

echo "Creating worktree:"
echo "  Branch: $BRANCH_NAME"
echo "  Path: $WORKTREE_PATH"
echo ""

# Check if worktree already exists
if [ -d "$WORKTREE_PATH" ]; then
    echo "Error: Worktree already exists at $WORKTREE_PATH"
    exit 1
fi

# Check if branch already exists
if git show-ref --verify --quiet "refs/heads/$BRANCH_NAME"; then
    echo "Branch $BRANCH_NAME already exists, checking it out..."
    git worktree add "$WORKTREE_PATH" "$BRANCH_NAME"
else
    echo "Creating new branch $BRANCH_NAME from main..."
    # Ensure main is up to date
    git fetch origin main
    git worktree add -b "$BRANCH_NAME" "$WORKTREE_PATH" origin/main
fi

echo ""
echo "✅ Worktree created successfully!"
echo ""
echo "Next steps:"
echo "  cd $WORKTREE_PATH"
echo "  # Make your changes"
echo "  git add ."
echo "  git commit -m \"$TYPE: your message\""
echo "  git push -u origin $BRANCH_NAME"
echo ""
echo "To remove worktree when done:"
echo "  git worktree remove $WORKTREE_PATH"
echo ""
