# Claude Code Integration

This document explains how to integrate Claude Hub agents with Claude Code using slash commands.

## Overview

Claude Code supports custom slash commands defined in `.claude/commands/`. We'll create symbolic links from there to our agent files, making them accessible as slash commands.

## Setup

### Option 1: Automatic Setup (Recommended)

Run the setup script:

```bash
cd ~/claude_hub
bash setup_claude_code_integration.sh
```

This creates symlinks for all agents, workflows, and meta-orchestrators.

### Option 2: Manual Setup

Create symlinks manually:

```bash
# Create .claude/commands directory if it doesn't exist
mkdir -p ~/.claude/commands

# Link workflow orchestrators
ln -s ~/claude_hub/workflows/wrk-zero-to-mvp-zoe.md ~/.claude/commands/zero-to-mvp.md
ln -s ~/claude_hub/workflows/wrk-feature-flow-felix.md ~/.claude/commands/feature.md
ln -s ~/claude_hub/workflows/wrk-legacy-modernize-leo.md ~/.claude/commands/modernize.md
ln -s ~/claude_hub/workflows/wrk-debug-sprint-debbie.md ~/.claude/commands/debug.md
ln -s ~/claude_hub/workflows/wrk-quality-pass-quinn.md ~/.claude/commands/quality.md
ln -s ~/claude_hub/workflows/wrk-github-gardener-greta.md ~/.claude/commands/garden.md

# Link specialist agents (most commonly used)
ln -s ~/claude_hub/agents/agn-recommendations-robert.md ~/.claude/commands/analyze.md
ln -s ~/claude_hub/agents/agn-debugger-dave.md ~/.claude/commands/fix.md

# Link meta-orchestrators
ln -s ~/claude_hub/meta/mta-dev-conductor-doug.md ~/.claude/commands/conduct.md
```

## Available Slash Commands

After setup, you'll have these commands available:

### Workflow Commands

```bash
/zero-to-mvp     # Take idea from concept to deployed MVP
/feature         # Add a feature to existing codebase
/modernize       # Modernize legacy codebase
/debug           # Fix a bug systematically
/quality         # Run comprehensive quality checks
/garden          # Clean up and maintain repository
```

### Specialist Commands

```bash
/analyze         # Analyze codebase and make recommendations
/fix             # Debug and fix an issue
```

### Meta Commands

```bash
/conduct         # Coordinate multiple workflows
```

## Usage Examples

### Start a New MVP

```bash
/zero-to-mvp
```

Then provide your idea:
```
I want to build a habit tracker app with daily streaks and reminders.
```

### Add a Feature

```bash
/feature
```

Then describe the feature:
```
Add CSV export functionality to the reports page.
```

### Modernize Legacy Code

```bash
/modernize
```

Claude will analyze and create a modernization plan.

### Fix a Bug

```bash
/debug
```

Then describe the bug:
```
Users getting 500 error when trying to log in.
```

### Run Quality Checks

```bash
/quality
```

Runs linting, testing, security scans, and generates a report.

### Clean Up Repository

```bash
/garden
```

Cleans up branches, triages issues, updates dependencies.

## Command Arguments

Some commands support arguments:

```bash
# Debug specific issue
/debug --issue 123

# Run quality check on specific files
/quality src/components/task-form.tsx

# Modernize specific module
/modernize --focus backend
```

## Creating Custom Commands

You can create your own slash commands:

1. Create a markdown file in `~/claude_hub/custom/`
2. Follow the agent format (see templates)
3. Link it: `ln -s ~/claude_hub/custom/my-command.md ~/.claude/commands/my-command.md`
4. Use it: `/my-command`

Example custom command (`~/claude_hub/custom/review-pr.md`):

```markdown
# review-pr

You are a PR reviewer. Review the current PR for:

1. Code quality
2. Security issues
3. Test coverage
4. Documentation

Provide a detailed review with:
- ✅ What's good
- ⚠️ Issues to fix
- 💡 Suggestions

Use agn-code-reviewer-carl for analysis.
```

Then:
```bash
ln -s ~/claude_hub/custom/review-pr.md ~/.claude/commands/review-pr.md
```

Use:
```bash
/review-pr
```

## Troubleshooting

### Command Not Found

If `/command` doesn't work:

1. Check symlink exists:
   ```bash
   ls -la ~/.claude/commands/
   ```

2. Check symlink points to correct file:
   ```bash
   readlink ~/.claude/commands/feature.md
   ```

3. Recreate symlink if broken:
   ```bash
   rm ~/.claude/commands/feature.md
   ln -s ~/claude_hub/workflows/wrk-feature-flow-felix.md ~/.claude/commands/feature.md
   ```

### Permission Denied

Make sure agent files are readable:

```bash
chmod +r ~/claude_hub/workflows/*.md
chmod +r ~/claude_hub/agents/*.md
chmod +r ~/claude_hub/meta/*.md
```

### Command Loads But Doesn't Work

The agent file might have syntax errors. Validate:

```bash
cat ~/.claude/commands/feature.md
```

## Best Practices

### 1. Use Short Command Names

Bad:
```bash
/workflow-feature-flow-felix
```

Good:
```bash
/feature
```

### 2. Group Related Commands

```bash
/feature       # Add feature
/feature-test  # Add feature with extra test focus
/feature-docs  # Add feature with extra documentation
```

### 3. Document Your Commands

Create a command reference:

```bash
cat ~/.claude/commands/README.md
```

### 4. Version Control Your Custom Commands

Keep custom commands in `~/claude_hub/custom/` so they're version controlled.

## Integration with Git

Commands can interact with git automatically:

```bash
# Automatically creates issue, branch, and worktree
/feature "Add dark mode toggle"
```

Behind the scenes:
1. Creates GitHub issue
2. Creates branch: `feat/234-add-dark-mode`
3. Creates worktree: `~/dev/in-progress/my-app/feat-234/`
4. Ready to code!

## Advanced Usage

### Chaining Commands

```bash
# Add feature and immediately run quality checks
/feature "Add CSV export"
# ... feature implemented ...
/quality
# ... quality checks pass ...
/garden  # Clean up afterwards
```

### Using with Project Context

Claude Code maintains context. Commands can reference previous conversation:

```
You: "I'm working on the reports page. It's slow."
Claude: "Let me analyze..."

You: /analyze
Claude: [Runs agn-recommendations-robert, finds N+1 queries]

You: "Fix the N+1 queries"
Claude: [Uses agn-backend-specialist-ben to fix]

You: /quality
Claude: [Verifies fixes pass quality gates]
```

## Automation

### Pre-commit Hook

Add to `.git/hooks/pre-commit`:

```bash
#!/bin/bash
# Run quality checks before commit
claude-code /quality --fast
```

### CI Integration

Add to `.github/workflows/ci.yml`:

```yaml
- name: Quality Check
  run: claude-code /quality
```

## Reference

### All Workflow Commands

| Command | Description | Agent |
|---------|-------------|-------|
| `/zero-to-mvp` | Idea to deployed MVP | wrk-zero-to-mvp-zoe |
| `/feature` | Add feature | wrk-feature-flow-felix |
| `/modernize` | Modernize legacy code | wrk-legacy-modernize-leo |
| `/debug` | Fix bugs | wrk-debug-sprint-debbie |
| `/quality` | Quality checks | wrk-quality-pass-quinn |
| `/garden` | Repository maintenance | wrk-github-gardener-greta |

### All Specialist Commands

| Command | Description | Agent |
|---------|-------------|-------|
| `/analyze` | Analyze codebase | agn-recommendations-robert |
| `/fix` | Debug and fix | agn-debugger-dave |

### All Meta Commands

| Command | Description | Agent |
|---------|-------------|-------|
| `/conduct` | Coordinate workflows | mta-dev-conductor-doug |

## Next Steps

1. Run setup script: `bash ~/claude_hub/setup_claude_code_integration.sh`
2. Try a command: `/feature "My new feature"`
3. Create custom commands for your workflow
4. Share your custom commands with the team!

---

**Happy coding with Claude Hub! 🚀**
