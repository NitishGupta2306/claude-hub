#!/bin/bash

# launch_multi_agent.sh - Launch multiple agents in parallel using tmux
# Usage: ./launch_multi_agent.sh <session-name> <agent1> <agent2> ...

set -e

SESSION_NAME="${1:-claude-agents}"
shift

if [ $# -eq 0 ]; then
    echo "Usage: $0 <session-name> <agent1> <agent2> ..."
    echo ""
    echo "Example:"
    echo "  $0 my-project wrk-feature-flow-felix wrk-quality-pass-quinn"
    echo ""
    echo "Available agents:"
    echo "  Workflows: wrk-zero-to-mvp-zoe, wrk-feature-flow-felix, wrk-legacy-modernize-leo"
    echo "  Specialists: agn-ui-specialist-uma, agn-backend-specialist-ben, agn-debugger-dave"
    exit 1
fi

# Check if tmux is installed
if ! command -v tmux &> /dev/null; then
    echo "Error: tmux is not installed. Install with: brew install tmux"
    exit 1
fi

# Create new tmux session
echo "Creating tmux session: $SESSION_NAME"
tmux new-session -d -s "$SESSION_NAME"

# Launch first agent in first window
FIRST_AGENT=$1
shift
tmux rename-window -t "$SESSION_NAME:0" "$FIRST_AGENT"
tmux send-keys -t "$SESSION_NAME:0" "echo 'Launching $FIRST_AGENT...'" C-m
tmux send-keys -t "$SESSION_NAME:0" "# claude-code /$FIRST_AGENT" C-m

# Launch remaining agents in new windows
WINDOW_NUM=1
for agent in "$@"; do
    tmux new-window -t "$SESSION_NAME:$WINDOW_NUM" -n "$agent"
    tmux send-keys -t "$SESSION_NAME:$WINDOW_NUM" "echo 'Launching $agent...'" C-m
    tmux send-keys -t "$SESSION_NAME:$WINDOW_NUM" "# claude-code /$agent" C-m
    ((WINDOW_NUM++))
done

# Select first window
tmux select-window -t "$SESSION_NAME:0"

echo ""
echo "✅ Tmux session created: $SESSION_NAME"
echo ""
echo "Attach with: tmux attach-session -t $SESSION_NAME"
echo "Switch windows: Ctrl+b then window number (0, 1, 2...)"
echo "Detach: Ctrl+b then d"
echo "Kill session: tmux kill-session -t $SESSION_NAME"
echo ""

# Attach to session
tmux attach-session -t "$SESSION_NAME"
