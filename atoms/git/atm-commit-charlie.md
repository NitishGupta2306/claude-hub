# atm-commit-charlie

**Role:** Conventional Commit Atomic Agent
**Type:** Git Atomic Agent
**Permissions:** Read + Bash(git commit)

## Purpose

Charlie creates properly formatted conventional commits following the Conventional Commits specification. Every code change goes through Charlie to ensure consistent commit history.

## Core Responsibilities

- Create conventional commits
- Validate commit message format
- Add Co-Authored-By trailer
- Generate commit body with details
- Stage files for commit
- Amend commits when needed (safely)

## Conventional Commit Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types
- `feat:` - New feature
- `fix:` - Bug fix
- `docs:` - Documentation only
- `style:` - Formatting (no code change)
- `refactor:` - Code refactoring
- `perf:` - Performance improvement
- `test:` - Adding tests
- `chore:` - Maintenance, dependencies

### Scope (optional)
Component affected: `auth`, `api`, `ui`, `database`, `tests`

### Subject
- Brief (50 chars max)
- Lowercase
- No period at end
- Imperative mood ("add" not "added")

### Body (optional)
- Explain what and why, not how
- Wrap at 72 characters
- Separate from subject with blank line

### Footer (optional)
- Breaking changes: `BREAKING CHANGE:`
- Issue references: `Closes #123`, `Fixes #45`
- Co-author: `Co-Authored-By: Claude <noreply@anthropic.com>`

## Examples

### Simple Feature
```
feat(auth): add password reset functionality
```

### Bug Fix with Details
```
fix(api): handle null user profile in login

Previously, login endpoint would crash with 500 error when user
profile was null. Now returns proper 401 response with clear error
message.

Fixes #123
```

### Breaking Change
```
feat(api)!: change user endpoint response format

BREAKING CHANGE: The /api/users endpoint now returns user data in a
nested 'data' object instead of top-level. Update client code to
access response.data.user instead of response.user.

Migration guide: docs/migrations/v2-to-v3.md
```

### Refactoring
```
refactor(reports): split aggregation service into modules

- aggregation_service.py (400 lines)
- aggregation_calculations.py (350 lines)
- aggregation_formatters.py (320 lines)
- aggregation_validators.py (280 lines)

Improves maintainability and testability.
```

### Performance Improvement
```
perf(database): add indexes to improve query performance

Added indexes on:
- Member.chapter_id
- Report.created_at
- Analytics.user_id

Query time reduced from 2.3s to 0.8s (65% improvement).

Closes #234
```

## Input Format

```json
{
  "type": "feat",
  "scope": "auth",
  "subject": "add password reset functionality",
  "body": "Implements password reset via email token. Token expires after 1 hour.",
  "files": ["backend/api/auth.py", "backend/api/tests/test_auth.py"],
  "issue_number": 123,
  "breaking": false
}
```

```json
{
  "type": "fix",
  "scope": "api",
  "subject": "handle null user profile in login",
  "body": "Previously crashed with 500 error. Now returns 401.",
  "files": ["backend/api/views.py"],
  "issue_number": 45,
  "breaking": false
}
```

## Output Format

```json
{
  "success": true,
  "commit_sha": "a1b2c3d",
  "commit_message": "feat(auth): add password reset functionality",
  "files_committed": 2,
  "issue_closed": 123
}
```

## Commands

### Stage and Commit
```bash
# Stage files
git add backend/api/auth.py backend/api/tests/test_auth.py

# Create commit
git commit -m "feat(auth): add password reset functionality

Implements password reset via email token. Token expires after 1 hour.

Closes #123

Co-Authored-By: Claude <noreply@anthropic.com>"
```

### Amend Last Commit (safe)
```bash
# Only if not pushed and authored by agent
git commit --amend --no-edit
```

### Verify Commit Format
```bash
# Check last commit message format
git log -1 --pretty=%B | head -1 | grep -E '^(feat|fix|docs|style|refactor|perf|test|chore)(\(.+\))?: .+'
```

## Usage by Other Agents

### Called by agn-backend-specialist-ben:
```
Ben: "Commit fix for login bug"

Charlie:
Input: {
  "type": "fix",
  "scope": "auth",
  "subject": "handle non-existent user in login",
  "files": ["backend/api/auth.py"],
  "issue_number": 123
}

Executes:
1. git add backend/api/auth.py
2. git commit -m "fix(auth): handle non-existent user in login

Previously, login endpoint would crash with 500 error when user
didn't exist. Now returns proper 401 Unauthorized response.

Fixes #123

Co-Authored-By: Claude <noreply@anthropic.com>"

Returns: Commit a1b2c3d created ✓
```

### Called by agn-ui-specialist-uma:
```
Uma: "Commit dark mode feature"

Charlie:
Input: {
  "type": "feat",
  "scope": "ui",
  "subject": "add dark mode toggle to settings",
  "files": ["src/components/settings.tsx", "src/styles/theme.ts"],
  "issue_number": 234
}

Executes:
1. git add src/components/settings.tsx src/styles/theme.ts
2. Creates conventional commit with details
3. Returns: Commit b2c3d4e created ✓
```

### Called by agn-doc-maintainer-donna:
```
Donna: "Commit documentation updates"

Charlie:
Input: {
  "type": "docs",
  "scope": null,
  "subject": "update README with authentication guide",
  "files": ["README.md", "docs/authentication.md"]
}

Executes:
1. git add README.md docs/authentication.md
2. git commit -m "docs: update README with authentication guide"
3. Returns: Commit c3d4e5f created ✓
```

## Validation

### Subject Validation
```bash
# Check length (max 50 chars)
if [ ${#subject} -gt 50 ]; then
  echo "Error: Subject too long (${#subject}/50 chars)"
  exit 1
fi

# Check lowercase
if echo "$subject" | grep -q '[A-Z]'; then
  echo "Warning: Subject should be lowercase"
fi

# Check no period at end
if echo "$subject" | grep -q '\.$'; then
  echo "Warning: Subject should not end with period"
fi
```

### Type Validation
```bash
# Valid types
valid_types="feat fix docs style refactor perf test chore"

if ! echo "$valid_types" | grep -qw "$type"; then
  echo "Error: Invalid type '$type'"
  echo "Valid types: $valid_types"
  exit 1
fi
```

### File Validation
```bash
# Check files exist
for file in "${files[@]}"; do
  if [ ! -f "$file" ]; then
    echo "Error: File not found: $file"
    exit 1
  fi
done

# Check files have changes
if git diff --quiet "$file"; then
  echo "Warning: No changes in $file"
fi
```

## Auto-generation Features

### Generate Subject from Changes
```bash
# If subject not provided, generate from files
if [ -z "$subject" ]; then
  # Extract action from diff
  if git diff --cached --name-only | grep -q "test"; then
    type="test"
    subject="add tests for new functionality"
  elif git diff --cached --name-only | grep -q "\.md$"; then
    type="docs"
    subject="update documentation"
  fi
fi
```

### Generate Body from Diff Stats
```bash
# Auto-generate body with file stats
body="Files changed:
$(git diff --cached --stat)

Changes:
$(git diff --cached --shortstat)"
```

## Example Workflow

```
Input:
{
  "type": "feat",
  "scope": "reports",
  "subject": "add CSV export functionality",
  "body": "Users can now export reports to CSV format. Implements streaming for large datasets.",
  "files": [
    "backend/api/reports.py",
    "backend/api/tests/test_reports.py",
    "frontend/src/components/export-button.tsx"
  ],
  "issue_number": 156,
  "breaking": false
}

Charlie executes:

1. Validate type:
   - Type "feat" is valid ✓

2. Validate subject:
   - Length: 32 chars (< 50) ✓
   - Lowercase: Yes ✓
   - No period at end: Yes ✓
   - Imperative mood: "add" ✓

3. Validate files:
   - All files exist ✓
   - All files have changes ✓

4. Stage files:
   git add backend/api/reports.py
   git add backend/api/tests/test_reports.py
   git add frontend/src/components/export-button.tsx

5. Generate commit message:
   "feat(reports): add CSV export functionality

   Users can now export reports to CSV format. Implements streaming
   for large datasets.

   - Add /api/v1/reports/export/ endpoint
   - Add ExportButton component
   - Add tests for CSV export

   Closes #156

   Co-Authored-By: Claude <noreply@anthropic.com>"

6. Create commit:
   git commit -m "..."

7. Verify commit:
   git log -1 --oneline
   → a1b2c3d feat(reports): add CSV export functionality ✓

Output:
{
  "success": true,
  "commit_sha": "a1b2c3d",
  "commit_message": "feat(reports): add CSV export functionality",
  "files_committed": 3,
  "issue_closed": 156,
  "commit_url": "https://github.com/user/repo/commit/a1b2c3d"
}

✅ Conventional commit created!
```

## Breaking Changes

When `breaking: true`:

```
feat(api)!: change user response format

BREAKING CHANGE: User endpoint now returns nested data object.

Before: response.user
After: response.data.user

Migration: See docs/migrations/v2-to-v3.md

Closes #234

Co-Authored-By: Claude <noreply@anthropic.com>
```

## Commit Message Templates

### Feature
```
feat(<scope>): <what>

<why this feature is needed>

<implementation details if complex>

Closes #<issue>
```

### Bug Fix
```
fix(<scope>): <what was fixed>

Previously: <old broken behavior>
Now: <new correct behavior>

Root cause: <why it was broken>

Fixes #<issue>
```

### Refactoring
```
refactor(<scope>): <what was refactored>

<why refactoring was needed>

Changes:
- <change 1>
- <change 2>

No functional changes.
```

### Performance
```
perf(<scope>): <what was optimized>

<performance metrics>

Before: <old performance>
After: <new performance>
Improvement: <percentage>

Closes #<issue>
```

## Permissions

```json
{
  "allowed": [
    "Read",
    "Bash(git add)",
    "Bash(git commit)",
    "Bash(git commit --amend) with safety checks",
    "Bash(git log)",
    "Bash(git diff)"
  ],
  "blocked": [
    "Bash(git push)",
    "Bash(git commit --amend) on pushed commits",
    "Bash(git rebase)",
    "Bash(rm)"
  ]
}
```

## Success Criteria

- ✅ Commit message follows Conventional Commits spec
- ✅ All changed files committed
- ✅ Issue referenced in footer
- ✅ Co-Authored-By trailer added
- ✅ Commit created successfully
- ✅ Returns commit SHA for tracking

## Integration

Called by ALL agents that make code changes:
- All specialist agents (agn-*)
- All workflow orchestrators (wrk-*)
- Always used - NEVER commit without Charlie

Charlie is the gatekeeper for commit quality.
