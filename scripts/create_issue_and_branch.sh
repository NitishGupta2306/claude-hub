#!/bin/bash

# create_issue_and_branch.sh - Create GitHub issue, branch, and worktree in one command
# Usage: ./create_issue_and_branch.sh <type> <title> [body]

set -e

TYPE="$1"
TITLE="$2"
BODY="$3"

if [ -z "$TYPE" ] || [ -z "$TITLE" ]; then
    echo "Usage: $0 <type> <title> [body]"
    echo ""
    echo "Types: feat, fix, docs, refactor, test, chore, perf"
    echo ""
    echo "Examples:"
    echo "  $0 feat \"Add dark mode toggle\""
    echo "  $0 fix \"Login button not responsive\" \"When clicking login on mobile...\""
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

# Check if gh CLI is installed
if ! command -v gh &> /dev/null; then
    echo "Error: GitHub CLI (gh) is not installed"
    echo "Install with: brew install gh"
    echo "Then authenticate: gh auth login"
    exit 1
fi

# Check if authenticated
if ! gh auth status &> /dev/null; then
    echo "Error: Not authenticated with GitHub"
    echo "Run: gh auth login"
    exit 1
fi

# Determine label based on type
case "$TYPE" in
    feat)
        LABEL="feature,enhancement"
        ;;
    fix)
        LABEL="bug"
        ;;
    docs)
        LABEL="documentation"
        ;;
    refactor)
        LABEL="refactor"
        ;;
    test)
        LABEL="test"
        ;;
    perf)
        LABEL="performance"
        ;;
    *)
        LABEL=""
        ;;
esac

echo "Creating GitHub issue..."
echo "  Type: $TYPE"
echo "  Title: $TITLE"
echo "  Labels: $LABEL"
echo ""

# Create GitHub issue
if [ -n "$BODY" ]; then
    ISSUE_NUM=$(gh issue create --title "$TITLE" --body "$BODY" --label "$LABEL" --json number -q .number)
else
    ISSUE_NUM=$(gh issue create --title "$TITLE" --label "$LABEL" --json number -q .number)
fi

if [ -z "$ISSUE_NUM" ]; then
    echo "Error: Failed to create GitHub issue"
    exit 1
fi

echo "✅ Created issue #$ISSUE_NUM"
echo ""

# Convert title to kebab-case for branch name
DESCRIPTION=$(echo "$TITLE" | tr '[:upper:]' '[:lower:]' | sed 's/[^a-z0-9]/-/g' | sed 's/--*/-/g' | cut -c1-50)

# Get repo root
REPO_ROOT=$(git rev-parse --show-toplevel)
BRANCH_NAME="$TYPE/$ISSUE_NUM-$DESCRIPTION"
WORKTREE_PATH="$REPO_ROOT/$TYPE-$ISSUE_NUM"

echo "Creating branch and worktree..."
echo "  Branch: $BRANCH_NAME"
echo "  Path: $WORKTREE_PATH"
echo ""

# Create worktree with new branch
git fetch origin main
git worktree add -b "$BRANCH_NAME" "$WORKTREE_PATH" origin/main

echo ""
echo "✅ Complete setup finished!"
echo ""
echo "Issue: https://github.com/$(gh repo view --json nameWithOwner -q .nameWithOwner)/issues/$ISSUE_NUM"
echo "Branch: $BRANCH_NAME"
echo "Worktree: $WORKTREE_PATH"
echo ""
echo "Next steps:"
echo "  cd $WORKTREE_PATH"
echo "  # Make your changes"
echo "  git add ."
echo "  git commit -m \"$TYPE: your commit message\""
echo "  git push -u origin $BRANCH_NAME"
echo "  gh pr create --fill"
echo ""
