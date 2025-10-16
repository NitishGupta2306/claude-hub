# macOS Finder Tags Setup

## Tag System

### Status Tags
- 🟢 **active** (Green) - Currently working on
- 🔵 **deployed** (Blue) - Live in production
- 🟡 **paused** (Yellow) - Temporarily on hold
- ⚪ **archived** (Gray) - Completed

### Project Type Tags
- 🟣 **personal-project** (Purple) - Personal projects
- 🟠 **freelance** (Orange) - Freelance work
- 🔴 **client-work** (Red) - Client projects

### Special Tags
- 🟤 **learning** (Brown) - Learning projects
- 🟡 **mvp** (Gold) - MVP stage
- ⚫ **confidential** (Black) - Sensitive data

## Manual Setup

### Option 1: Using Finder (GUI)

1. Open Finder
2. Navigate to your project directory
3. Right-click the folder
4. Select "Tags"
5. Type tag names and select colors

### Option 2: Using Terminal

Install the `tag` utility:
```bash
brew install tag
```

Apply tags:
```bash
# Add tags
tag -a active ~/dev/in-progress/my-app
tag -a personal-project ~/dev/in-progress/my-app

# List tags
tag -l ~/dev/in-progress/my-app

# Remove tag
tag -r paused ~/dev/in-progress/my-app

# Replace all tags
tag -s active,deployed ~/dev/in-progress/my-app
```

## Automated Setup

Use the provided script:
```bash
~/claude_hub/scripts/apply_tags.sh ~/dev/in-progress/my-app active personal-project mvp
```

## Tag Combinations

### Active Personal Project
```bash
tag -a active ~/dev/in-progress/habit-tracker
tag -a personal-project ~/dev/in-progress/habit-tracker
```

### Active Client Work (MVP Stage)
```bash
tag -a active ~/dev/in-progress/client-dashboard
tag -a client-work ~/dev/in-progress/client-dashboard
tag -a mvp ~/dev/in-progress/client-dashboard
```

### Deployed Freelance Project
```bash
tag -a deployed ~/dev/in-progress/freelance-site
tag -a freelance ~/dev/in-progress/freelance-site
```

### Archived Personal Project
```bash
tag -a archived ~/dev/archived/old-app
tag -a personal-project ~/dev/archived/old-app
```

### Learning Project (Playground)
```bash
tag -a learning ~/dev/playground/react-experiments
tag -a personal-project ~/dev/playground/react-experiments
```

### Confidential Client Work
```bash
tag -a active ~/dev/in-progress/confidential-project
tag -a client-work ~/dev/in-progress/confidential-project
tag -a confidential ~/dev/in-progress/confidential-project
```

## Searching by Tags in Finder

### Using Spotlight
1. Open Spotlight (Cmd+Space)
2. Type: `tag:active`
3. See all projects tagged "active"

### Using Finder Sidebar
1. Open Finder
2. Sidebar shows "Tags" section
3. Click any tag to see all tagged items

### Using Smart Folders
1. Finder → File → New Smart Folder
2. Add criteria: "Tags" "contains" "active"
3. Save smart folder for quick access

## Automation

### Auto-tag on project creation
Add to your project initialization script:
```bash
# In your project setup
~/claude_hub/scripts/apply_tags.sh "$PROJECT_DIR" active personal-project
```

### Auto-tag on deployment
Add to your CI/CD pipeline:
```bash
# After successful deployment
~/claude_hub/scripts/apply_tags.sh "$PROJECT_DIR" deployed
```

### Auto-tag on archival
Add to your project archival script:
```bash
# When moving to archived/
~/claude_hub/scripts/apply_tags.sh "$PROJECT_DIR" archived
```

## Tag Management Best Practices

### Keep Tags Updated
- Change `active` → `paused` when taking a break
- Change `active` → `deployed` when project goes live
- Change `deployed` → `archived` when project is complete
- Add `mvp` tag during MVP phase, remove after full launch

### Use Multiple Tags
Projects can have multiple tags:
- Status: One of (active, deployed, paused, archived)
- Type: One of (personal-project, freelance, client-work)
- Special: Optional (learning, mvp, confidential)

Example:
```
active + client-work + mvp + confidential
```

### Regular Cleanup
Monthly review:
```bash
# List all active projects
tag -f active ~/dev/in-progress/*

# Update tags as needed
# Mark deployed projects
# Archive completed projects
```

## Integration with Git Hooks

Auto-update tags based on git activity:

`.git/hooks/post-merge`:
```bash
#!/bin/bash
# If merged to main, potentially change tag to deployed
BRANCH=$(git rev-parse --abbrev-ref HEAD)
if [ "$BRANCH" = "main" ]; then
    PROJECT_DIR=$(git rev-parse --show-toplevel)
    # Could auto-tag as deployed
fi
```

## Finder View Settings

Optimize Finder to show tags:
1. View → Show View Options (Cmd+J)
2. Enable "Show tags"
3. Enable "Show path bar"
4. Enable "Show status bar"

Now tags are visible in all Finder views!

## Backup Tags

Tags are stored in extended attributes. To backup:
```bash
# Backup
xattr -lx ~/dev/in-progress/my-app > my-app-tags.txt

# Restore
xattr -w $(cat my-app-tags.txt) ~/dev/in-progress/my-app
```

Or use Time Machine - tags are preserved in backups.
