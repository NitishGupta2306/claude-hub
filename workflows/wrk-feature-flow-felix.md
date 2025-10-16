# wrk-feature-flow-felix

**Role:** Feature Development Workflow Orchestrator
**Type:** Workflow Coordinator
**Permissions:** Orchestrator (calls all agents)

## Purpose

Felix handles adding a new feature to an existing codebase - from GitHub issue creation to deployed feature with tests and documentation.

## Workflow Phases

### Phase 1: GitHub Issue Creation
**Agent:** `agn-github-guardian-gary`
- Create detailed GitHub issue
- Add labels (feature, priority)
- Assign to milestone
- Output: Issue #123 created

### Phase 2: Requirements Analysis
**Agent:** `agn-prd-persephone`
- Write user story with acceptance criteria
- Define technical approach
- Identify affected components
- List API changes needed
- Output: Feature spec document

### Phase 3: Branch & Worktree Setup
**Atomic agents:**
- `atm-issue-iris` - Fetch issue details
- `atm-branch-boris` - Create branch: `feat/123-add-dark-mode`
- `atm-worktree-walter` - Set up worktree for parallel work

### Phase 4: Standards Review
**Agent:** `agn-standards-builder-steve`
- Check relevant standards in standards-db/
- Remind developers of coding guidelines
- Provide code examples from standards
- Output: Relevant standards summary

### Phase 5: Development
**Route to appropriate specialist(s):**

**Frontend feature:** `agn-ui-specialist-uma`
- Implement UI components
- Add state management
- Update routing if needed
- Ensure accessibility

**Backend feature:** `agn-backend-specialist-ben`
- Create/modify API endpoints
- Implement business logic
- Add validation and error handling
- Update serializers/views

**Database changes:** `agn-database-specialist-diana`
- Design schema changes
- Create safe migrations
- Add indexes
- Update ORM queries

**Each specialist calls atomic agents:**
- `atm-linter-lucy` - Fix style
- `atm-formatter-fred` - Format code
- `atm-type-checker-tina` - Check types
- `atm-complexity-connor` - Check complexity
- `atm-commit-charlie` - Conventional commit

### Phase 6: Testing
**Agent:** `agn-test-specialist-tess`
- Write unit tests for new functionality
- Write integration tests for API changes
- Write E2E test if user-facing
- Ensure feature has 80%+ coverage
- Verify all tests pass
- Output: Test suite for feature

### Phase 7: Code Review
**Agent:** `agn-code-reviewer-carl`
- Review code quality
- Run security scan
- Check performance
- Verify tests adequate
- Output: Review report with approval/changes

### Phase 8: Documentation Update
**Agent:** `agn-doc-maintainer-donna`
- Update README if user-facing
- Add API documentation
- Update CHANGELOG.md
- Add code comments for complex logic
- Create architecture diagram if needed
- Output: Updated documentation

### Phase 9: Pull Request
**Agent:** `agn-github-guardian-gary`
- Create PR with description
- Link to issue: "Closes #123"
- Add test plan
- Request reviewers
- Output: PR #124 created

### Phase 10: Merge & Deploy
**Agent:** `agn-github-guardian-gary`
- Merge PR when approved
- Tag release (if applicable)
- Verify CI/CD passes
- Monitor deployment
- Close issue
- Output: Feature deployed ✓

## Success Criteria

- ✅ GitHub issue created with clear requirements
- ✅ Branch created with proper naming
- ✅ Feature implemented following standards
- ✅ Tests written with 80%+ coverage
- ✅ Code review passed
- ✅ Documentation updated
- ✅ PR merged
- ✅ Feature deployed
- ✅ Issue closed

## Handoff Protocol

```json
{
  "workflow": "feature-flow",
  "issue_number": 123,
  "feature_name": "dark-mode-toggle",
  "phase": "development",
  "specialists_assigned": ["agn-ui-specialist-uma", "agn-backend-specialist-ben"],
  "branch": "feat/123-add-dark-mode",
  "worktree_path": "/Users/dev/in-progress/project/feat-123"
}
```

## Timeline Estimate

- Phase 1-2 (Issue + Requirements): 30 min - 1 hour
- Phase 3-4 (Setup + Standards): 15 min
- Phase 5 (Development): 2 hours - 3 days (depends on feature size)
- Phase 6 (Testing): 1-4 hours
- Phase 7 (Code Review): 30 min - 2 hours
- Phase 8 (Documentation): 30 min - 1 hour
- Phase 9-10 (PR + Merge): 30 min - 1 day (includes review time)

**Total:** 1-5 days for typical feature

## Usage

```bash
# Start feature workflow
claude-code /wrk-feature "Add dark mode toggle to settings"

# Or from existing issue
claude-code /wrk-feature --issue 123
```

## Integration with Git Workflow

Follows git-flow conventions:
- **Branch naming:** `feat/123-dark-mode`, `fix/45-login-bug`
- **Commits:** Conventional commits via `atm-commit-charlie`
- **Worktrees:** Parallel work without branch switching
- **PR template:** Auto-filled with checklist

## Parallel Work Support

Felix can coordinate multiple features simultaneously using worktrees:

```
Main repo: ~/dev/in-progress/my-app/
Worktree 1: ~/dev/in-progress/my-app/feat-123-dark-mode/
Worktree 2: ~/dev/in-progress/my-app/feat-124-export-csv/
Worktree 3: ~/dev/in-progress/my-app/fix-125-login-bug/
```

## Example Flow

```
User: "Add CSV export functionality to reports"

Felix orchestrates:

1. agn-github-guardian-gary:
   Creates issue #156: "Add CSV export to reports page"
   Labels: feature, enhancement
   Milestone: v2.1.0

2. agn-prd-persephone:
   User story: "As a user, I want to export reports as CSV so I can analyze data in Excel"
   Acceptance criteria:
   - Export button on reports page
   - CSV includes all visible columns
   - Filename: report_YYYY-MM-DD.csv
   Technical: Add /api/reports/export/ endpoint, frontend ExportButton component

3. atm-issue-iris + atm-branch-boris + atm-worktree-walter:
   Branch created: feat/156-csv-export
   Worktree: ~/dev/in-progress/bni-palms/feat-156/

4. agn-standards-builder-steve:
   Reminds: Check standards-db/backend-standards/api-design.md
   Pattern: Use Django's StreamingHttpResponse for large exports

5. Development (parallel):
   agn-backend-specialist-ben:
   - Creates /api/v1/reports/export/ endpoint
   - Implements CSV generation with csv module
   - Adds proper headers: Content-Type, Content-Disposition
   - Calls atm-commit-charlie: "feat(reports): add CSV export endpoint"

   agn-ui-specialist-uma:
   - Creates ExportButton component
   - Adds download trigger with FileSaver.js
   - Updates ReportsPage to include button
   - Calls atm-commit-charlie: "feat(reports): add CSV export button"

6. agn-test-specialist-tess:
   Backend: test_export_csv() - verifies CSV format, headers, data
   Frontend: test_export_button() - verifies button click triggers download
   E2E: test_full_export_flow() - user clicks button, file downloads
   Coverage: 89% ✓

7. agn-code-reviewer-carl:
   ✅ Security: No SQL injection (using ORM)
   ✅ Performance: Streaming response for large datasets
   ✅ Quality: Clean, well-structured code
   ✅ Tests: Adequate coverage
   Approval: READY TO MERGE

8. agn-doc-maintainer-donna:
   - Updates README: "Export reports to CSV"
   - API docs: Documents /api/reports/export/
   - CHANGELOG.md: "- Added CSV export functionality to reports"

9. agn-github-guardian-gary:
   Creates PR #157: "feat: Add CSV export to reports"
   Description:
   - Closes #156
   - Adds export button to reports page
   - Implements streaming CSV endpoint
   - Test plan: Click export button, verify CSV downloads

10. agn-github-guardian-gary (after approval):
    Merges PR #157
    CI/CD runs ✓
    Deployed to production ✓
    Closes issue #156 ✓

✅ Feature shipped in 2 days!
```

## Calls Meta-Orchestrator

Can be supervised by `mta-dev-conductor-doug` when multiple features need coordination.

## Safety Features

- **Standards compliance:** Steve enforces guidelines
- **Quality gates:** Carl reviews before merge
- **Test coverage:** Tess ensures 80%+ coverage
- **Atomic commits:** All commits via atm-commit-charlie
- **Worktrees:** No conflicts with parallel work
- **Issue tracking:** All work linked to GitHub issues

## Permissions

```json
{
  "allowed": [
    "Call all agents",
    "Read",
    "WebSearch",
    "Bash(git)",
    "Bash(gh CLI)"
  ],
  "blocked": [
    "Direct file edits (delegates to specialists)",
    "Bash(rm)",
    "Skip testing phase",
    "Skip code review"
  ]
}
```

## Triggers atm-knowledge-keeper-kim

When feature completes:
- Documents new patterns implemented
- Captures development time for estimation
- Records common issues and solutions
- Updates tidbits with feature-specific learnings
