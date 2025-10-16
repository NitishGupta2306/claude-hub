# Getting Started with Claude Hub

Welcome to Claude Hub! This guide will help you set up and start using your global agent system.

## Quick Start (5 minutes)

### 1. Run Setup Scripts

```bash
# Make scripts executable and initialize git
cd ~/claude_hub
chmod +x *.sh scripts/*.sh
bash init_git_repo.sh

# Setup Claude Code integration
bash setup_claude_code_integration.sh

# Optional: Initialize tidbits index
cd ~/dev/tidbits
bash ~/claude_hub/scripts/tidbits_indexer.sh
```

### 2. Verify Installation

```bash
# Check directory structure
ls -la ~/claude_hub
ls -la ~/dev

# Check Claude Code commands
ls -la ~/.claude/commands

# Check scripts are executable
ls -lh ~/claude_hub/scripts
```

### 3. Try Your First Command

Start Claude Code and try:
```
/feature "Add a greeting function"
```

You should see **wrk-feature-flow-felix** activate!

## What You Have

### 🎭 13 Specialist Agents
- **agn-brainstorm-brian** - Research & ideation
- **agn-mvp-mike** - MVP definition
- **agn-prd-persephone** - Product requirements
- **agn-standards-builder-steve** - Standards & structure
- **agn-github-guardian-gary** - GitHub management
- **agn-recommendations-robert** - Code analysis
- **agn-ui-specialist-uma** - Frontend development
- **agn-backend-specialist-ben** - Backend development
- **agn-database-specialist-diana** - Database architecture
- **agn-test-specialist-tess** - Testing
- **agn-code-reviewer-carl** - Code review
- **agn-debugger-dave** - Debugging
- **agn-doc-maintainer-donna** - Documentation

### 🔄 6 Workflow Orchestrators
- **wrk-zero-to-mvp-zoe** - Idea to deployed MVP
- **wrk-feature-flow-felix** - Feature development
- **wrk-legacy-modernize-leo** - Legacy modernization
- **wrk-debug-sprint-debbie** - Bug fixing
- **wrk-quality-pass-quinn** - Quality checks
- **wrk-github-gardener-greta** - Repository maintenance

### ⚛️ 10+ Atomic Agents
- Git operations (issue-iris, branch-boris, commit-charlie, worktree-walter)
- Code quality (linter-lucy, formatter-fred, type-checker-tina, security-scanner-sam)
- Analysis (complexity-connor, performance-penny)
- Learning (knowledge-keeper-kim)

### 🎯 3 Meta-Orchestrators
- **mta-dev-conductor-doug** - Multi-workflow coordination
- **mta-quality-quinn** - Organization-wide quality
- **mta-ci-coordinator-cici** - CI/CD management

### 🛠️ 7 Automation Scripts
- **launch_multi_agent.sh** - Tmux multi-agent launcher
- **setup_worktree.sh** - Git worktree creation
- **create_issue_and_branch.sh** - Issue + branch + worktree
- **visual_feedback.sh** - Spinner for long operations
- **tidbits_indexer.sh** - Knowledge base indexing
- **apply_tags.sh** - macOS Finder tags
- **migrate_project.sh** - Project migration

### 📚 Documentation & Templates
- Standards database template
- PR template
- Issue templates (bug, feature, docs, performance)
- Project initialization template
- Permission configurations

## Common Workflows

### Starting a New MVP

```bash
/zero-to-mvp
```

Then describe your idea:
```
I want to build a habit tracker app.
Users can add daily habits, track streaks, and get reminders.
```

Claude will orchestrate:
1. **Brian** validates the idea
2. **Mike** defines MVP scope
3. **Persephone** writes PRD
4. **Steve** creates standards-db/
5. **Gary** sets up GitHub repo
6. **Uma + Ben + Diana** build the app
7. **Tess** adds tests
8. **Carl** reviews code
9. **Donna** creates docs
10. **Gary** deploys to production

Result: Deployed MVP in 2-4 weeks!

### Adding a Feature

```bash
/feature "Add CSV export to reports page"
```

Claude will:
1. Create GitHub issue
2. Create branch: `feat/234-csv-export`
3. Create worktree for parallel work
4. Implement feature (frontend + backend)
5. Write tests
6. Run quality checks
7. Create PR
8. Merge and deploy

### Fixing a Bug

```bash
/debug "Users getting 500 error on login"
```

Claude will:
1. Reproduce the bug
2. Analyze logs and traces
3. Find root cause
4. Implement fix
5. Add regression test
6. Document pattern in tidbits/
7. Create PR

### Running Quality Checks

```bash
/quality
```

Claude runs:
- Linting (ESLint, ruff)
- Formatting (Prettier, Black)
- Type checking (TypeScript, mypy)
- Security scanning
- Performance analysis
- Test coverage check
- Code review

Gets a pass/fail report with specific issues.

### Modernizing Legacy Code

```bash
/modernize
```

Claude analyzes and:
1. Identifies security issues (CRITICAL)
2. Finds performance problems
3. Detects N+1 queries
4. Adds missing tests
5. Updates dependencies
6. Improves documentation
7. Creates prioritized roadmap

## Using Scripts

### Create Issue + Branch + Worktree

```bash
~/claude_hub/scripts/create_issue_and_branch.sh feat "Add dark mode toggle"
```

Creates:
- GitHub issue #234
- Branch: `feat/234-add-dark-mode`
- Worktree: `~/dev/in-progress/my-app/feat-234/`

### Setup Worktree for Existing Issue

```bash
~/claude_hub/scripts/setup_worktree.sh feat 234
```

### Apply Finder Tags

```bash
~/claude_hub/scripts/apply_tags.sh ~/dev/in-progress/my-app active personal-project mvp
```

### Index Tidbits

```bash
~/claude_hub/scripts/tidbits_indexer.sh
```

### Migrate Project

```bash
~/claude_hub/scripts/migrate_project.sh ~/Development/old-project in-progress
```

## Tidbits (Knowledge Base)

Tidbits automatically captures knowledge as you work.

### Searching Tidbits

```bash
# By keyword
grep -r "N+1 query" ~/dev/tidbits/

# By tag
grep -r "#performance" ~/dev/tidbits/

# By date
ls ~/dev/tidbits/2025-10-17/

# View index
cat ~/dev/tidbits/index.md
```

### How Tidbits Are Created

Automatically when:
- Fixing bugs (root cause documented)
- Optimizing performance (metrics captured)
- Implementing complex features (approach documented)
- Discovering patterns (best practices saved)

## Aliases (Optional)

Add to `~/.zshrc` or `~/.bashrc`:

```bash
# Claude Hub
export CLAUDE_HUB="$HOME/claude_hub"

# Scripts
alias cworktree="$CLAUDE_HUB/scripts/setup_worktree.sh"
alias cissue="$CLAUDE_HUB/scripts/create_issue_and_branch.sh"
alias cindex="$CLAUDE_HUB/scripts/tidbits_indexer.sh"
alias ctags="$CLAUDE_HUB/scripts/apply_tags.sh"
alias cmigrate="$CLAUDE_HUB/scripts/migrate_project.sh"

# Navigation
alias cdev="cd ~/dev/in-progress"
alias carch="cd ~/dev/archived"
alias cplay="cd ~/dev/playground"
alias ctidbits="cd ~/dev/tidbits"
```

Then use:
```bash
cworktree feat 234
cissue feat "Add CSV export"
cindex
```

## Troubleshooting

### Scripts Not Executable

```bash
chmod +x ~/claude_hub/*.sh ~/claude_hub/scripts/*.sh
```

### Commands Not Found

```bash
# Verify symlinks
ls -la ~/.claude/commands/

# Recreate symlinks
bash ~/claude_hub/setup_claude_code_integration.sh
```

### Tidbits Not Working

```bash
# Create tidbits directory
mkdir -p ~/dev/tidbits/$(date +%Y-%m-%d)

# Create first tidbit manually
cat > ~/dev/tidbits/$(date +%Y-%m-%d)/test.md << 'EOF'
# Test Tidbit
This is a test.
EOF

# Index
bash ~/claude_hub/scripts/tidbits_indexer.sh
```

## Next Steps

### Week 1: Learn the System
- Try `/feature` with a simple feature
- Try `/debug` with a simple bug
- Run `/quality` on existing code
- Explore tidbits as they accumulate

### Week 2: Integrate into Workflow
- Use worktrees for parallel development
- Apply Finder tags to projects
- Set up aliases for common commands
- Run tidbits indexer weekly

### Week 3: Advanced Usage
- Try `/zero-to-mvp` with a new idea
- Use `/modernize` on legacy code
- Coordinate multiple workflows with `/conduct`
- Create custom slash commands

### Month 1: Review Progress
- Check tidbits count (should have 20+)
- Review time savings
- Customize agents for your workflow
- Share with team if applicable

## Tips for Success

### 1. Trust the System
Let agents do their job. They follow best practices and capture knowledge automatically.

### 2. Search Tidbits First
Before solving a problem, search tidbits. You might have solved it before!

### 3. Use Worktrees
Work on multiple features/bugs without branch switching. It's a game-changer.

### 4. Run Quality Checks
Use `/quality` before every PR. Catches issues early.

### 5. Document in Tidbits
When you learn something, it's automatically captured. Review tidbits weekly to reinforce learning.

### 6. Keep Standards Updated
As your team evolves, update standards-db/ to reflect new patterns and practices.

### 7. Celebrate Knowledge
After 50 tidbits, celebrate! After 100, you have a real knowledge base. After 250, you're unstoppable.

## Getting Help

- **Documentation:** All files in `~/claude_hub/` are documented
- **Agent Specs:** `~/claude_hub/agents/`, `workflows/`, `atoms/`, `meta/`
- **Integration:** `~/claude_hub/CLAUDE_CODE_INTEGRATION.md`
- **Summary:** `~/claude_hub/CLAUDE_HUB_SUMMARY.md`
- **Tidbits:** Search your knowledge base first!

## Feedback & Contributions

Found a bug? Have an idea? Want to share a pattern?

1. Document in tidbits/
2. Create an issue (practice with your own system!)
3. Implement improvement
4. Update this guide

## Philosophy

> "Every problem solved once becomes a pattern for the future. Knowledge compounds over time."

Claude Hub embodies this philosophy. Each bug fixed, feature built, and pattern discovered makes you and your team faster, smarter, and more effective.

Welcome to the future of AI-assisted development!

---

🚀 **Happy coding with Claude Hub!**

🤖 Generated with [Claude Code](https://claude.com/claude-code)
