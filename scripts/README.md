# Automation Scripts

## Setup

Make all scripts executable:
```bash
chmod +x ~/claude_hub/scripts/*.sh
```

## Available Scripts

### 1. launch_multi_agent.sh
Launch multiple agents in parallel using tmux.

```bash
./launch_multi_agent.sh my-project wrk-feature-flow-felix wrk-quality-pass-quinn
```

### 2. setup_worktree.sh
Create a git worktree for parallel development.

```bash
./setup_worktree.sh feat 123 dark-mode
./setup_worktree.sh fix 45 login-error
```

### 3. create_issue_and_branch.sh
Create GitHub issue, branch, and worktree in one command.

```bash
./create_issue_and_branch.sh feat "Add dark mode toggle"
./create_issue_and_branch.sh fix "Login button not responsive" "When clicking login on mobile..."
```

### 4. visual_feedback.sh
Provide visual feedback for long-running operations.

```bash
./visual_feedback.sh "Running tests" npm test
./visual_feedback.sh "Building project" npm run build
```

### 5. tidbits_indexer.sh
Generate searchable index of all tidbits.

```bash
./tidbits_indexer.sh
```

Run this weekly or after adding multiple tidbits to keep the index current.

### 6. apply_tags.sh
Apply macOS Finder tags to project directories.

```bash
./apply_tags.sh ~/dev/in-progress/my-app active personal-project
./apply_tags.sh ~/dev/in-progress/client-site active client-work mvp
```

### 7. migrate_project.sh
Migrate existing project to new dev/ structure.

```bash
./migrate_project.sh ~/Development/my-app in-progress
./migrate_project.sh ~/old-projects/archived-app archived
```

## Integration with Aliases

Add to your `~/.zshrc` or `~/.bashrc`:

```bash
# Claude Hub Scripts
export CLAUDE_HUB="$HOME/claude_hub"
alias cworktree="$CLAUDE_HUB/scripts/setup_worktree.sh"
alias cissue="$CLAUDE_HUB/scripts/create_issue_and_branch.sh"
alias cindex="$CLAUDE_HUB/scripts/tidbits_indexer.sh"
alias ctags="$CLAUDE_HUB/scripts/apply_tags.sh"
alias cmigrate="$CLAUDE_HUB/scripts/migrate_project.sh"
alias cmulti="$CLAUDE_HUB/scripts/launch_multi_agent.sh"
```

Then use:
```bash
cworktree feat 123 dark-mode
cissue feat "Add CSV export"
cindex
```

## Automation with Cron

Run tidbits indexer weekly:
```bash
# Add to crontab: crontab -e
0 9 * * 1 $HOME/claude_hub/scripts/tidbits_indexer.sh
```
