#!/bin/bash

# init_git_repo.sh - Initialize git repository for Claude Hub
# Run this from ~/claude_hub/ directory

set -e

echo "🚀 Initializing Git repository for Claude Hub"
echo ""

# Check if we're in the right directory
if [ ! -d "agents" ] || [ ! -d "workflows" ]; then
    echo "Error: Please run this script from the claude_hub directory"
    echo "Usage: cd ~/claude_hub && bash init_git_repo.sh"
    exit 1
fi

# Check if already a git repo
if [ -d ".git" ]; then
    echo "⚠️  Git repository already initialized"
    read -p "Reinitialize? This will remove existing git history! [y/N]: " confirm
    if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
        echo "Aborted"
        exit 0
    fi
    rm -rf .git
fi

# Initialize git
echo "📦 Initializing git repository..."
git init
echo ""

# Create .gitignore
echo "📝 Creating .gitignore..."
cat > .gitignore << 'EOF'
# OS files
.DS_Store
Thumbs.db

# IDE
.vscode/
.idea/
*.swp

# Logs
*.log
logs/

# Temporary files
*.tmp
*.bak
*~

# Context files (Claude-specific)
context-claude-*/

# User-specific scripts
scripts/user_*.sh

# Private configs
config/private/
EOF
echo "✅ .gitignore created"
echo ""

# Make scripts executable
echo "🔧 Making scripts executable..."
chmod +x scripts/*.sh
echo "✅ Scripts are now executable"
echo ""

# Initial commit
echo "💾 Creating initial commit..."
git add .
git commit -m "feat: initialize Claude Hub agent system

- Add 13 specialist agents
- Add 6 workflow orchestrators
- Add 10+ atomic agents
- Add 3 meta-orchestrators
- Add automation scripts
- Add templates and documentation
- Add permission configurations
- Initialize tidbits learning system

🤖 Generated with Claude Code
https://claude.com/claude-code

Co-Authored-By: Claude <noreply@anthropic.com>"
echo "✅ Initial commit created"
echo ""

# Check if gh CLI is available
if command -v gh &> /dev/null; then
    echo "🌐 GitHub CLI detected"
    read -p "Create GitHub repository? [y/N]: " create_github

    if [[ "$create_github" =~ ^[Yy]$ ]]; then
        read -p "Repository name [claude-hub]: " repo_name
        repo_name=${repo_name:-claude-hub}

        read -p "Make repository private? [Y/n]: " private_repo
        if [[ "$private_repo" =~ ^[Nn]$ ]]; then
            visibility="--public"
        else
            visibility="--private"
        fi

        echo ""
        echo "Creating GitHub repository: $repo_name ($visibility)"
        gh repo create "$repo_name" $visibility --source=. --remote=origin --push

        echo ""
        echo "✅ Repository created and pushed to GitHub!"
        echo "   View at: $(gh repo view --json url -q .url)"
    fi
else
    echo "ℹ️  GitHub CLI not installed. To create remote repository:"
    echo "   1. Install: brew install gh"
    echo "   2. Authenticate: gh auth login"
    echo "   3. Create repo: gh repo create claude-hub --private --source=. --push"
fi

echo ""
echo "🎉 Git repository initialized successfully!"
echo ""
echo "Next steps:"
echo "  1. Make scripts executable (done ✓)"
echo "  2. Review .gitignore (created ✓)"
echo "  3. Push to remote (if not done)"
echo ""
echo "To add a remote manually:"
echo "  git remote add origin https://github.com/username/claude-hub.git"
echo "  git push -u origin main"
echo ""
