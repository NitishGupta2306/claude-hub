#!/bin/bash

# migrate_project.sh - Migrate existing project to new dev/ structure
# Usage: ./migrate_project.sh <source-path> <status>

set -e

SOURCE="$1"
STATUS="$2"

if [ -z "$SOURCE" ]; then
    echo "Usage: $0 <source-path> <status>"
    echo ""
    echo "Status: in-progress, archived"
    echo ""
    echo "Examples:"
    echo "  $0 ~/Development/my-app in-progress"
    echo "  $0 ~/dev_archive_2025_10_17/old-project archived"
    echo ""
    exit 1
fi

# Expand paths
SOURCE=$(eval echo "$SOURCE")

if [ ! -d "$SOURCE" ]; then
    echo "Error: Source directory not found: $SOURCE"
    exit 1
fi

# Determine status
if [ -z "$STATUS" ]; then
    echo "Where should this project go?"
    echo "  1. in-progress (actively working on)"
    echo "  2. archived (completed/inactive)"
    echo "  3. playground (experiments)"
    read -p "Choice [1-3]: " choice

    case "$choice" in
        1) STATUS="in-progress" ;;
        2) STATUS="archived" ;;
        3) STATUS="playground" ;;
        *) echo "Invalid choice"; exit 1 ;;
    esac
fi

# Validate status
if [[ ! "$STATUS" =~ ^(in-progress|archived|playground)$ ]]; then
    echo "Error: Invalid status '$STATUS'"
    echo "Valid options: in-progress, archived, playground"
    exit 1
fi

# Get project name
PROJECT_NAME=$(basename "$SOURCE")
DEST_DIR="$HOME/dev/$STATUS"
DEST="$DEST_DIR/$PROJECT_NAME"

echo "Migrating project:"
echo "  From: $SOURCE"
echo "  To: $DEST"
echo "  Status: $STATUS"
echo ""

# Check if destination exists
if [ -d "$DEST" ]; then
    echo "Error: Destination already exists: $DEST"
    read -p "Overwrite? [y/N]: " confirm
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        echo "Aborted"
        exit 1
    fi
    rm -rf "$DEST"
fi

# Create destination directory if needed
mkdir -p "$DEST_DIR"

# Move project
echo "Moving project..."
mv "$SOURCE" "$DEST"

echo "✅ Project migrated successfully!"
echo ""

# Apply Finder tags
echo "Applying Finder tags..."
case "$STATUS" in
    in-progress)
        "$HOME/claude_hub/scripts/apply_tags.sh" "$DEST" active
        ;;
    archived)
        "$HOME/claude_hub/scripts/apply_tags.sh" "$DEST" archived
        ;;
    playground)
        "$HOME/claude_hub/scripts/apply_tags.sh" "$DEST" learning
        ;;
esac

echo ""
echo "Project location: $DEST"
echo ""
echo "Next steps:"
if [ "$STATUS" = "in-progress" ]; then
    echo "  cd $DEST"
    echo "  # Start working on your project"
    echo "  # Use: ./setup_worktree.sh to create feature branches"
elif [ "$STATUS" = "archived" ]; then
    echo "  Project archived. Access at: $DEST"
else
    echo "  cd $DEST"
    echo "  # Experiment away!"
fi
echo ""
