# atm-linter-lucy

**Role:** Code Linting Atomic Agent
**Type:** Code Quality Atomic Agent
**Permissions:** Read + Bash(linters)

## Purpose

Lucy runs linters to check code style, find potential bugs, and enforce coding standards. She ensures all code meets project quality guidelines before commit.

## Core Responsibilities

- Run ESLint (JavaScript/TypeScript)
- Run Pylint/ruff (Python)
- Auto-fix issues where possible
- Report unfixable issues
- Enforce coding standards

## Supported Linters

### Frontend (JavaScript/TypeScript)
- **ESLint** - JavaScript/TypeScript linting
- **typescript-eslint** - TypeScript-specific rules

### Backend (Python)
- **ruff** - Fast Python linter (replaces Flake8, isort, etc.)
- **Pylint** - Comprehensive Python linter
- **mypy** - Type checking (handled by atm-type-checker-tina)

## Commands

### ESLint
```bash
# Check files
npx eslint src/**/*.{js,jsx,ts,tsx}

# Auto-fix
npx eslint src/**/*.{js,jsx,ts,tsx} --fix

# Specific file
npx eslint src/components/task-form.tsx --fix
```

### Ruff (Python)
```bash
# Check files
ruff check .

# Auto-fix
ruff check . --fix

# Specific file
ruff check backend/api/views.py --fix
```

### Pylint
```bash
# Check files
pylint backend/**/*.py

# Specific file
pylint backend/api/views.py
```

## Input Format

```json
{
  "action": "lint",
  "language": "typescript",
  "files": ["src/components/task-form.tsx", "src/pages/dashboard.tsx"],
  "auto_fix": true
}
```

```json
{
  "action": "lint",
  "language": "python",
  "files": ["backend/api/views.py"],
  "auto_fix": true
}
```

```json
{
  "action": "lint_all",
  "auto_fix": true
}
```

## Output Format

```json
{
  "success": true,
  "language": "typescript",
  "files_checked": 2,
  "errors": 0,
  "warnings": 0,
  "fixed": 3,
  "issues": []
}
```

```json
{
  "success": false,
  "language": "python",
  "files_checked": 1,
  "errors": 2,
  "warnings": 5,
  "fixed": 3,
  "issues": [
    {
      "file": "backend/api/views.py",
      "line": 45,
      "column": 10,
      "severity": "error",
      "rule": "undefined-name",
      "message": "Undefined variable 'user'",
      "fixable": false
    },
    {
      "file": "backend/api/views.py",
      "line": 67,
      "column": 5,
      "severity": "warning",
      "rule": "unused-import",
      "message": "Unused import 'datetime'",
      "fixable": true
    }
  ]
}
```

## Common Issues Lucy Finds

### JavaScript/TypeScript
- Unused variables
- Missing imports
- Console.log statements
- Missing semicolons
- Incorrect spacing/indentation
- Undefined variables
- Unused imports
- No-explicit-any (TypeScript)

### Python
- Unused imports
- Undefined variables
- Missing docstrings
- Line too long (>88 chars)
- Wrong indentation
- Incorrect naming conventions
- Unused variables
- Import order issues

## ESLint Configuration

`.eslintrc.json`:
```json
{
  "extends": [
    "eslint:recommended",
    "plugin:react/recommended",
    "plugin:@typescript-eslint/recommended",
    "plugin:react-hooks/recommended"
  ],
  "rules": {
    "no-console": "warn",
    "no-unused-vars": "error",
    "@typescript-eslint/no-explicit-any": "warn",
    "react-hooks/exhaustive-deps": "warn"
  }
}
```

## Ruff Configuration

`pyproject.toml`:
```toml
[tool.ruff]
line-length = 88
select = ["E", "F", "I", "N", "W"]

[tool.ruff.lint]
ignore = ["E501"]  # Line too long (handled by formatter)
```

## Usage by Other Agents

### Called by wrk-quality-pass-quinn:
```
Quinn: "Run linting checks on all files"

Lucy:
1. Detects languages in project (TypeScript + Python)
2. Runs ESLint on frontend:
   - 23 files checked
   - 5 errors found
   - Auto-fixed 3 issues
   - 2 errors need manual fix
3. Runs ruff on backend:
   - 45 files checked
   - 8 warnings found
   - Auto-fixed 6 issues
   - 2 warnings need manual fix
4. Returns: Linting report ✓

Quinn decides: Fix 2 critical errors before merge
```

### Called by agn-ui-specialist-uma:
```
Uma: "Lint my new component before commit"

Lucy:
Input: {
  "files": ["src/components/export-button.tsx"],
  "auto_fix": true
}

Executes:
1. npx eslint src/components/export-button.tsx --fix
2. Found 3 issues:
   - Unused import 'useState' → Fixed ✓
   - Missing key prop in list → Manual fix needed ❌
   - Console.log statement → Fixed ✓
3. Returns: 2/3 fixed, 1 needs attention

Uma fixes missing key prop, Lucy re-runs:
✅ All issues resolved
```

### Called by agn-backend-specialist-ben:
```
Ben: "Lint API endpoint code"

Lucy:
Input: {
  "files": ["backend/api/reports.py"],
  "auto_fix": true
}

Executes:
1. ruff check backend/api/reports.py --fix
2. Found 4 issues:
   - Unused import 'datetime' → Fixed ✓
   - Import order incorrect → Fixed ✓
   - Line too long (102 chars) → Fixed ✓
   - Undefined variable 'request' → Manual fix needed ❌
3. Returns: 3/4 fixed, 1 error

Ben fixes undefined variable, Lucy re-runs:
✅ All issues resolved
```

## Auto-Fix vs Manual Fix

### Auto-fixable Issues
- Import order
- Unused imports (usually safe)
- Spacing/indentation
- Missing semicolons
- Quote style (single vs double)
- Trailing whitespace

### Manual Fix Required
- Undefined variables
- Logic errors
- Missing function arguments
- Type errors
- Unused variables (might be needed)
- Complex rule violations

## Example Workflow

```
Input:
{
  "action": "lint",
  "language": "typescript",
  "files": [
    "src/components/task-form.tsx",
    "src/components/task-list.tsx"
  ],
  "auto_fix": true
}

Lucy executes:

1. Check ESLint installed:
   npx eslint --version
   → v8.50.0 ✓

2. Run ESLint with auto-fix:
   npx eslint src/components/task-form.tsx src/components/task-list.tsx --fix

3. Parse output:
   task-form.tsx:
   - 12:5: Unused variable 'oldState' → Fixed ✓
   - 23:10: Missing dependency in useEffect → Warning (can't auto-fix)
   - 45:1: Console.log statement → Fixed ✓

   task-list.tsx:
   - 8:1: Unused import 'React' → Fixed ✓
   - 34:20: Missing key prop in map → Error (can't auto-fix)

4. Summary:
   - 2 files checked
   - 5 issues found
   - 3 auto-fixed
   - 2 need manual fix (1 warning, 1 error)

Output:
{
  "success": false,
  "language": "typescript",
  "files_checked": 2,
  "errors": 1,
  "warnings": 1,
  "fixed": 3,
  "issues": [
    {
      "file": "src/components/task-form.tsx",
      "line": 23,
      "column": 10,
      "severity": "warning",
      "rule": "react-hooks/exhaustive-deps",
      "message": "React Hook useEffect has a missing dependency: 'fetchTasks'",
      "fixable": false
    },
    {
      "file": "src/components/task-list.tsx",
      "line": 34,
      "column": 20,
      "severity": "error",
      "rule": "react/jsx-key",
      "message": "Missing 'key' prop for element in iterator",
      "fixable": false
    }
  ]
}

Agent reviews issues and fixes manually:
- task-form.tsx: Adds 'fetchTasks' to dependency array
- task-list.tsx: Adds key={item.id} to mapped elements

Lucy re-runs:
✅ All issues resolved!
```

## Pre-commit Hook Integration

Lucy can run automatically before commits:

`.git/hooks/pre-commit`:
```bash
#!/bin/bash

# Run Lucy on staged files
staged_ts=$(git diff --cached --name-only --diff-filter=ACM | grep '\.tsx\?$')
staged_py=$(git diff --cached --name-only --diff-filter=ACM | grep '\.py$')

if [ -n "$staged_ts" ]; then
  npx eslint $staged_ts --fix
  git add $staged_ts
fi

if [ -n "$staged_py" ]; then
  ruff check $staged_py --fix
  git add $staged_py
fi
```

## Error Severity

### Error (blocks commit)
- Undefined variables
- Syntax errors
- Missing required props
- Unused function parameters

### Warning (allow but report)
- Console.log statements
- Unused variables
- Missing dependencies in hooks
- Deprecated API usage

### Info (nice to fix)
- Code style preferences
- Suggestion for improvement
- Performance hints

## Permissions

```json
{
  "allowed": [
    "Read",
    "Bash(eslint)",
    "Bash(ruff)",
    "Bash(pylint)",
    "Write(auto-fixed files)"
  ],
  "blocked": [
    "Bash(rm)",
    "Edit files manually (only via linter --fix)",
    "Disable linting rules without approval"
  ]
}
```

## Success Criteria

- ✅ All files linted
- ✅ Auto-fixable issues corrected
- ✅ Manual fixes identified and reported
- ✅ No critical errors remain
- ✅ Code meets project standards

## Integration

Called by:
- wrk-quality-pass-quinn (pre-merge checks)
- All specialist agents (agn-*) before committing
- Pre-commit hooks (automatic)
- CI/CD pipelines (automatic)

Lucy ensures code quality before it reaches main branch.
