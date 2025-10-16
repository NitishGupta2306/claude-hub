#!/bin/bash

# setup_claude_code_integration.sh - Setup Claude Code slash commands
# Run this to integrate Claude Hub agents with Claude Code

set -e

echo "🚀 Setting up Claude Code Integration"
echo ""

# Check if .claude directory exists
if [ ! -d "$HOME/.claude" ]; then
    echo "📁 Creating ~/.claude directory..."
    mkdir -p "$HOME/.claude/commands"
else
    echo "✓ ~/.claude directory exists"
fi

# Create commands directory
mkdir -p "$HOME/.claude/commands"
echo "✓ ~/.claude/commands directory ready"
echo ""

echo "🔗 Creating symlinks for workflow commands..."

# Workflow orchestrators
ln -sf "$HOME/claude_hub/workflows/wrk-zero-to-mvp-zoe.md" "$HOME/.claude/commands/zero-to-mvp.md"
echo "  ✓ /zero-to-mvp → wrk-zero-to-mvp-zoe"

ln -sf "$HOME/claude_hub/workflows/wrk-feature-flow-felix.md" "$HOME/.claude/commands/feature.md"
echo "  ✓ /feature → wrk-feature-flow-felix"

ln -sf "$HOME/claude_hub/workflows/wrk-legacy-modernize-leo.md" "$HOME/.claude/commands/modernize.md"
echo "  ✓ /modernize → wrk-legacy-modernize-leo"

ln -sf "$HOME/claude_hub/workflows/wrk-debug-sprint-debbie.md" "$HOME/.claude/commands/debug.md"
echo "  ✓ /debug → wrk-debug-sprint-debbie"

ln -sf "$HOME/claude_hub/workflows/wrk-quality-pass-quinn.md" "$HOME/.claude/commands/quality.md"
echo "  ✓ /quality → wrk-quality-pass-quinn"

ln -sf "$HOME/claude_hub/workflows/wrk-github-gardener-greta.md" "$HOME/.claude/commands/garden.md"
echo "  ✓ /garden → wrk-github-gardener-greta"

echo ""
echo "🔗 Creating symlinks for specialist commands..."

# Commonly used specialists
ln -sf "$HOME/claude_hub/agents/agn-recommendations-robert.md" "$HOME/.claude/commands/analyze.md"
echo "  ✓ /analyze → agn-recommendations-robert"

ln -sf "$HOME/claude_hub/agents/agn-debugger-dave.md" "$HOME/.claude/commands/fix.md"
echo "  ✓ /fix → agn-debugger-dave"

ln -sf "$HOME/claude_hub/agents/agn-ui-specialist-uma.md" "$HOME/.claude/commands/ui.md"
echo "  ✓ /ui → agn-ui-specialist-uma"

ln -sf "$HOME/claude_hub/agents/agn-backend-specialist-ben.md" "$HOME/.claude/commands/backend.md"
echo "  ✓ /backend → agn-backend-specialist-ben"

echo ""
echo "🔗 Creating symlinks for meta commands..."

# Meta orchestrators
ln -sf "$HOME/claude_hub/meta/mta-dev-conductor-doug.md" "$HOME/.claude/commands/conduct.md"
echo "  ✓ /conduct → mta-dev-conductor-doug"

ln -sf "$HOME/claude_hub/meta/mta-quality-quinn.md" "$HOME/.claude/commands/enforce-quality.md"
echo "  ✓ /enforce-quality → mta-quality-quinn"

ln -sf "$HOME/claude_hub/meta/mta-ci-coordinator-cici.md" "$HOME/.claude/commands/ci.md"
echo "  ✓ /ci → mta-ci-coordinator-cici"

echo ""
echo "📝 Creating command reference..."

# Create a command reference in .claude/commands
cat > "$HOME/.claude/commands/README.md" << 'EOF'
# Claude Hub Commands

## Workflow Commands

- `/zero-to-mvp` - Take idea from concept to deployed MVP
- `/feature` - Add a feature to existing codebase
- `/modernize` - Modernize legacy codebase
- `/debug` - Fix a bug systematically
- `/quality` - Run comprehensive quality checks
- `/garden` - Clean up and maintain repository

## Specialist Commands

- `/analyze` - Analyze codebase and make recommendations
- `/fix` - Debug and fix an issue
- `/ui` - Frontend development tasks
- `/backend` - Backend development tasks

## Meta Commands

- `/conduct` - Coordinate multiple workflows
- `/enforce-quality` - Organization-wide quality enforcement
- `/ci` - CI/CD coordination

## Usage

```bash
# Start new MVP
/zero-to-mvp

# Add feature
/feature "Add dark mode toggle"

# Fix bug
/debug "Users getting 500 error on login"

# Run quality checks
/quality

# Clean up repo
/garden
```

For full documentation, see:
~/claude_hub/CLAUDE_CODE_INTEGRATION.md
EOF

echo "✓ Command reference created at ~/.claude/commands/README.md"

echo ""
echo "🎉 Claude Code integration complete!"
echo ""
echo "Available commands:"
echo "  Workflows:   /zero-to-mvp, /feature, /modernize, /debug, /quality, /garden"
echo "  Specialists: /analyze, /fix, /ui, /backend"
echo "  Meta:        /conduct, /enforce-quality, /ci"
echo ""
echo "Try it out:"
echo "  claude-code"
echo "  > /feature \"Add CSV export\""
echo ""
echo "View all commands:"
echo "  cat ~/.claude/commands/README.md"
echo ""
echo "Full documentation:"
echo "  cat ~/claude_hub/CLAUDE_CODE_INTEGRATION.md"
echo ""
