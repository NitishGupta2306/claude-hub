#!/bin/bash

# visual_feedback.sh - Provide visual feedback for long-running operations
# Usage: ./visual_feedback.sh <message> <command>

MESSAGE="$1"
shift
COMMAND="$@"

if [ -z "$MESSAGE" ] || [ -z "$COMMAND" ]; then
    echo "Usage: $0 <message> <command>"
    echo ""
    echo "Examples:"
    echo "  $0 'Running tests' npm test"
    echo "  $0 'Building project' npm run build"
    exit 1
fi

# Spinner frames
SPINNER_FRAMES=("⠋" "⠙" "⠹" "⠸" "⠼" "⠴" "⠦" "⠧" "⠇" "⠏")

# Start spinner in background
spin() {
    local i=0
    while true; do
        printf "\r${MESSAGE}... ${SPINNER_FRAMES[$i]} "
        i=$(( (i + 1) % ${#SPINNER_FRAMES[@]} ))
        sleep 0.1
    done
}

# Start spinner
spin &
SPINNER_PID=$!

# Ensure spinner is killed on exit
trap "kill $SPINNER_PID 2>/dev/null" EXIT

# Run command and capture output
OUTPUT_FILE=$(mktemp)
START_TIME=$(date +%s)

if eval "$COMMAND" > "$OUTPUT_FILE" 2>&1; then
    END_TIME=$(date +%s)
    DURATION=$((END_TIME - START_TIME))

    # Kill spinner
    kill $SPINNER_PID 2>/dev/null
    wait $SPINNER_PID 2>/dev/null

    printf "\r${MESSAGE}... ✅ Done (${DURATION}s)\n"

    # Show output if verbose
    if [ "$VERBOSE" = "1" ]; then
        cat "$OUTPUT_FILE"
    fi

    rm "$OUTPUT_FILE"
    exit 0
else
    END_TIME=$(date +%s)
    DURATION=$((END_TIME - START_TIME))

    # Kill spinner
    kill $SPINNER_PID 2>/dev/null
    wait $SPINNER_PID 2>/dev/null

    printf "\r${MESSAGE}... ❌ Failed (${DURATION}s)\n"
    echo ""
    echo "Error output:"
    cat "$OUTPUT_FILE"

    rm "$OUTPUT_FILE"
    exit 1
fi
