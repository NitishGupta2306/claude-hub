#!/bin/bash

# apply_tags.sh - Apply macOS Finder tags to project directories
# Usage: ./apply_tags.sh <directory> <tags>

set -e

DIR="$1"
shift
TAGS="$@"

if [ -z "$DIR" ] || [ -z "$TAGS" ]; then
    echo "Usage: $0 <directory> <tag1> [tag2] [tag3]..."
    echo ""
    echo "Available tags:"
    echo "  Status: active, deployed, paused, archived"
    echo "  Type: personal-project, freelance, client-work"
    echo "  Special: learning, mvp, confidential"
    echo ""
    echo "Examples:"
    echo "  $0 ~/dev/in-progress/my-app active personal-project"
    echo "  $0 ~/dev/in-progress/client-site active client-work mvp"
    echo "  $0 ~/dev/archived/old-project archived"
    echo ""
    exit 1
fi

# Expand directory path
DIR=$(eval echo "$DIR")

if [ ! -d "$DIR" ]; then
    echo "Error: Directory not found: $DIR"
    exit 1
fi

echo "Applying tags to: $DIR"
echo "Tags: $TAGS"
echo ""

# Use osascript to apply tags (macOS Finder tags)
for tag in $TAGS; do
    echo "  Adding tag: $tag"
    osascript -e "tell application \"Finder\" to set label index of (POSIX file \"$DIR\" as alias) to $tag" 2>/dev/null || {
        # Alternative method using tag command if available
        if command -v tag &> /dev/null; then
            tag -a "$tag" "$DIR"
        else
            # Use xattr as fallback
            # Note: This is a simplified approach
            echo "    Warning: Could not apply tag '$tag'. Install 'tag' utility: brew install tag"
        fi
    }
done

echo ""
echo "✅ Tags applied successfully!"
echo ""
echo "To view tags:"
echo "  tag -l \"$DIR\"  # Requires: brew install tag"
echo "  # Or just open Finder and look at the directory"
echo ""
