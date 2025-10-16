# wrk-github-gardener-greta

**Role:** GitHub Repository Maintenance Workflow Orchestrator
**Type:** Workflow Coordinator
**Permissions:** Orchestrator (calls all agents)

## Purpose

Greta maintains healthy GitHub repositories - managing issues, PRs, branches, releases, and ensuring proper git hygiene. She's the gardener who keeps your repo clean and organized.

## Workflow Phases

### Phase 1: Repository Health Check
**Agent:** `agn-github-guardian-gary`
- Check for stale branches
- Find stale PRs (>2 weeks old)
- Check for unresolved issues
- Verify branch protection rules active
- Check CI/CD status
- Output: Repository health report

### Phase 2: Issue Management
**Atomic agents:**
- `atm-issue-iris` - Triage new issues
  - Add labels (bug, feature, documentation, etc.)
  - Assign to milestones
  - Request more info if needed
  - Link related issues
  - Close duplicates

### Phase 3: Branch Cleanup
**Atomic agents:**
- `atm-branch-boris` - Manage branches
  - Delete merged branches
  - Identify stale branches (>1 month, no activity)
  - Suggest branches for deletion
  - Clean up local branches

### Phase 4: Pull Request Management
**Agent:** `agn-code-reviewer-carl`
- Review open PRs
- Check if CI passing
- Request reviews if needed
- Nudge stale PRs
- Close abandoned PRs
- Output: PR status report

### Phase 5: Release Management
**Agent:** `agn-github-guardian-gary`
- Check if ready for release
- Create release notes from CHANGELOG
- Tag release (semantic versioning)
- Create GitHub release
- Update version numbers
- Output: Release created

### Phase 6: Documentation Sync
**Agent:** `agn-doc-maintainer-donna`
- Ensure README is current
- Verify documentation links work
- Check for outdated screenshots
- Update contributor list
- Sync docs with actual code
- Output: Documentation status

### Phase 7: Dependency Updates
**Agent:** `agn-backend-specialist-ben` + `agn-ui-specialist-uma`
- Check for outdated dependencies
- Review security advisories
- Update dependencies (patch versions safe)
- Test after updates
- Create PR for major updates
- Output: Dependency update report

### Phase 8: CI/CD Maintenance
**Agent:** `agn-github-guardian-gary`
- Check workflow success rate
- Update GitHub Actions versions
- Optimize CI/CD performance
- Fix failing workflows
- Output: CI/CD status report

### Phase 9: Standards Enforcement
**Agent:** `agn-standards-builder-steve`
- Verify PR template being used
- Check commit message conventions
- Ensure branch naming followed
- Verify .gitignore complete
- Output: Standards compliance report

### Phase 10: Cleanup & Organization
**Agent:** `agn-github-guardian-gary`
- Archive old projects
- Update project boards
- Clean up labels
- Update milestones
- Close completed milestones
- Output: Cleanup summary

## Repository Health Metrics

### 🟢 HEALTHY
- All CI/CD passing
- No stale branches
- PRs reviewed within 48 hours
- Issues triaged within 24 hours
- Dependencies up to date
- Documentation current

### 🟡 NEEDS ATTENTION
- Some failing CI workflows
- 1-5 stale branches
- PRs pending >1 week
- Some issues unlabeled
- Minor dependency updates available
- Minor documentation gaps

### 🔴 UNHEALTHY
- Multiple failing CI workflows
- >5 stale branches
- PRs abandoned >2 weeks
- Issues not triaged
- Security vulnerabilities in dependencies
- Documentation significantly outdated

## GitHub Hygiene Checklist

### Issues ✅
- [ ] New issues triaged within 24 hours
- [ ] All issues have labels
- [ ] Issues assigned to milestones
- [ ] Duplicates closed and linked
- [ ] Stale issues (>3 months) reviewed

### Pull Requests ✅
- [ ] PRs reviewed within 48 hours
- [ ] All PRs use template
- [ ] CI/CD passing before merge
- [ ] Merged branches deleted
- [ ] Stale PRs closed or nudged

### Branches ✅
- [ ] Main/master protected
- [ ] Feature branches follow naming: feat/123-description
- [ ] Merged branches deleted
- [ ] No branches >1 month old with no activity
- [ ] Worktree branches cleaned up

### Releases ✅
- [ ] Semantic versioning followed (MAJOR.MINOR.PATCH)
- [ ] Release notes generated from CHANGELOG
- [ ] Tags created for releases
- [ ] GitHub releases published
- [ ] Version numbers updated

### Dependencies ✅
- [ ] No security vulnerabilities
- [ ] Patch updates applied
- [ ] Minor updates reviewed
- [ ] Major updates tested and planned
- [ ] Dependency audit run monthly

### Documentation ✅
- [ ] README current
- [ ] CHANGELOG updated
- [ ] API docs generated
- [ ] Links working
- [ ] Screenshots current

## Repository Health Report Template

```markdown
# Repository Health Report: [Repo Name]

**Generated:** 2025-10-17
**Status:** 🟢 HEALTHY / 🟡 NEEDS ATTENTION / 🔴 UNHEALTHY

---

## Summary
- Open Issues: 12 (2 new, 10 in progress)
- Open PRs: 3 (all active)
- Stale Branches: 2
- CI/CD Status: 95% passing
- Security Vulnerabilities: 0
- Last Release: v2.3.1 (5 days ago)

---

## Issues Status

### New Issues (2)
- #234 [bug] Login button not responsive - **NEEDS TRIAGE**
- #235 [feature] Add export to PDF - Assigned to milestone v2.4

### In Progress (10)
- 8 issues actively being worked on ✓
- 2 issues awaiting response

### Stale Issues (1)
- #187 (120 days old) - Suggest closing or updating

**Action:** Triage #234, follow up on #187

---

## Pull Requests

### Active PRs (3)
- PR #145: "feat: Add dark mode" (2 days old) - CI passing ✓
- PR #146: "fix: Resolve login bug" (1 day old) - Awaiting review
- PR #147: "docs: Update README" (3 hours old) - CI passing ✓

**Action:** Review #146, merge #147

---

## Branch Cleanup

### Merged Branches (5) - **READY TO DELETE**
- feat/123-dark-mode
- fix/124-login-bug
- docs/125-readme-update
- feat/126-export-csv
- fix/127-validation

### Stale Branches (2)
- feat/89-notification-system (45 days, no commits)
  **Action:** Check with owner, likely delete
- fix/92-analytics-bug (32 days, no commits)
  **Action:** Review, then delete if abandoned

**Action:** Delete 5 merged branches, review 2 stale

---

## CI/CD Status

### GitHub Actions
- Tests: 98% success rate ✓
- Linting: 100% passing ✓
- Deploy to staging: 95% success
- Deploy to production: 100% ✓

**Issue:** Staging deployment failing on Windows runner
**Action:** Update workflow to use ubuntu-latest

---

## Dependencies

### Security Vulnerabilities: 0 ✅

### Outdated Packages
- **Patch updates (safe):** 8
  - react: 18.2.0 → 18.2.1
  - django: 4.2.7 → 4.2.8
  - [6 more...]

- **Minor updates (review):** 3
  - typescript: 5.2.0 → 5.3.0
  - postgres: 15.3 → 16.0
  - [1 more...]

- **Major updates (test first):** 2
  - webpack: 5.88.0 → 6.0.0 (breaking changes)
  - node: 18.x → 20.x (LTS)

**Action:** Apply patch updates, review minor updates

---

## Documentation Status ✅

- [x] README.md current
- [x] CHANGELOG.md updated
- [x] API docs generated
- [x] All links working
- [ ] Architecture diagram (last updated 3 months ago)

**Action:** Update architecture diagram

---

## Releases

### Latest Release: v2.3.1 (5 days ago)
- Type: Patch (bug fixes)
- Status: Deployed to production ✓

### Next Release: v2.4.0 (planned)
- Type: Minor (new features)
- ETA: 2 weeks
- Features: 5 completed, 3 in progress

**Action:** Continue v2.4.0 development

---

## Standards Compliance ✅

- [x] All PRs use template
- [x] Commit messages follow convention
- [x] Branch naming consistent
- [x] .gitignore complete
- [x] Branch protection enabled

---

## Recommended Actions

### Immediate (Today)
1. Delete 5 merged branches (5 min)
2. Triage issue #234 (10 min)
3. Review and merge PR #147 (15 min)

### This Week
1. Review stale branches #89 and #92 (30 min)
2. Apply 8 patch dependency updates (1 hour)
3. Update architecture diagram (2 hours)
4. Fix staging deployment issue (1 hour)

### This Month
1. Close or update stale issue #187
2. Review and test minor dependency updates
3. Plan major dependency updates (webpack, node)

---

## Overall Assessment

**Status:** 🟢 HEALTHY

**Strengths:**
- CI/CD highly reliable
- No security vulnerabilities
- Issues being triaged and addressed
- Regular releases

**Areas for Improvement:**
- Proactive branch cleanup needed
- Architecture diagram needs update
- Minor dependency updates pending

**Conclusion:** Repository is in good health. Follow recommended actions to maintain hygiene.
```

## Success Criteria

- ✅ Repository health status determined
- ✅ Stale branches cleaned up
- ✅ Issues triaged and labeled
- ✅ PRs reviewed and merged/closed
- ✅ Dependencies checked for vulnerabilities
- ✅ CI/CD workflows healthy
- ✅ Documentation current
- ✅ Standards enforced

## Timeline Estimate

**Weekly gardening:**
- Phase 1-2 (Health Check + Issues): 15-30 min
- Phase 3 (Branch Cleanup): 10-15 min
- Phase 4 (PR Management): 15-30 min
- Phase 5-6 (Releases + Docs): 15-20 min
- Phase 7-8 (Dependencies + CI): 20-30 min
- Phase 9-10 (Standards + Cleanup): 10-15 min

**Total:** 1.5-2.5 hours per week

**Monthly deep clean:**
- Full audit: 2-3 hours
- Dependency updates: 2-4 hours
- Documentation overhaul: 3-5 hours
- **Total:** 1 day per month

## Usage

```bash
# Weekly health check
claude-code /wrk-github-gardener

# Branch cleanup only
claude-code /wrk-github-gardener --branches

# Full monthly audit
claude-code /wrk-github-gardener --deep-clean

# Dependency update check
claude-code /wrk-github-gardener --dependencies

# Generate report only
claude-code /wrk-github-gardener --report
```

## Handoff Protocol

```json
{
  "workflow": "github-gardener",
  "repository": "bni-palms-analytics",
  "health_status": "healthy",
  "actions_taken": {
    "branches_deleted": 5,
    "issues_triaged": 2,
    "prs_merged": 2,
    "dependencies_updated": 8
  },
  "next_run": "2025-10-24"
}
```

## Automation Opportunities

Greta can run automatically via scheduled GitHub Actions:

```yaml
# .github/workflows/repo-gardening.yml
name: Repository Gardening

on:
  schedule:
    - cron: '0 9 * * 1'  # Every Monday at 9am

jobs:
  garden:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      - name: Run GitHub Gardener
        run: claude-code /wrk-github-gardener --report
      - name: Create issue with report
        run: gh issue create --title "Weekly Repository Health Report" --body-file report.md
```

## Example Flow

```
User: "Clean up the GitHub repository"

Greta orchestrates:

1. agn-github-guardian-gary (Health Check):
   - 12 open issues (2 need triage)
   - 3 open PRs (all active)
   - 7 branches ready to delete (merged)
   - 2 stale branches
   - CI/CD: 95% passing (1 workflow failing)
   - Dependencies: 8 patch updates available

   Status: 🟡 NEEDS ATTENTION

2. Issue Management:
   atm-issue-iris:
   - Issue #234 [bug] "Login button not responsive"
     * Adds label: bug, priority:high, ui
     * Assigns to milestone: v2.3.2
     * Assigns to: agn-ui-specialist-uma
   - Issue #235 [feature] "Add PDF export"
     * Adds label: feature, enhancement
     * Assigns to milestone: v2.4.0

3. Branch Cleanup:
   atm-branch-boris:
   - Deletes 7 merged branches:
     * feat/123-dark-mode
     * fix/124-login-bug
     * docs/125-readme-update
     * feat/126-export-csv
     * fix/127-validation
     * feat/128-notifications
     * fix/129-analytics

   - Reviews stale branches:
     * feat/89-notification-system (45 days old)
       - Last commit: "WIP: notification service"
       - Action: Notifies owner, schedules deletion in 7 days
     * fix/92-analytics-bug (32 days old)
       - Merged to main manually (forgot to delete)
       - Action: Deletes immediately

4. PR Management:
   agn-code-reviewer-carl:
   - PR #145 "feat: Add dark mode" (2 days old):
     * CI passing ✓
     * Code review: ✅ APPROVED
     * Action: MERGE

   - PR #146 "fix: Resolve login bug" (1 day old):
     * CI passing ✓
     * Needs review
     * Action: Assigns reviewer

   - PR #147 "docs: Update README" (3 hours old):
     * CI passing ✓
     * Simple docs change
     * Action: MERGE

5. Release Check:
   agn-github-guardian-gary:
   - Last release: v2.3.1 (5 days ago)
   - Commits since release: 12
   - Breaking changes: No
   - New features: 2
   - Bug fixes: 3

   Recommendation: Ready for v2.4.0 release (2 weeks)

6. Documentation Sync:
   agn-doc-maintainer-donna:
   - README.md: Current ✓
   - CHANGELOG.md: Up to date ✓
   - API docs: Generated ✓
   - Links: All working ✓
   - Architecture diagram: Outdated (3 months old)
     * Action: Creates updated diagram with Mermaid

7. Dependency Updates:
   agn-backend-specialist-ben + agn-ui-specialist-uma:

   Patch updates (safe, auto-apply):
   - react: 18.2.0 → 18.2.1 ✓
   - django: 4.2.7 → 4.2.8 ✓
   - postgres: 15.3 → 15.4 ✓
   - [5 more...] ✓

   atm-commit-charlie: "chore(deps): update dependencies to latest patches"

   Security scan:
   - npm audit: 0 vulnerabilities ✓
   - Safety (Python): 0 vulnerabilities ✓

8. CI/CD Maintenance:
   agn-github-guardian-gary:
   - Issue: Staging deployment failing (5% failure rate)
   - Root cause: Windows runner intermittent failures
   - Fix: Updates workflow to use ubuntu-latest
   - Commits fix, CI now 100% passing ✓

9. Standards Enforcement:
   agn-standards-builder-steve:
   - All PRs using template ✓
   - Commit messages conventional ✓
   - Branch naming consistent ✓
   - .gitignore complete ✓

10. Final Report:
    agn-github-guardian-gary:

    ✅ REPOSITORY GARDENING COMPLETE

    Actions taken:
    - Deleted 8 branches (7 merged + 1 stale)
    - Triaged 2 issues
    - Merged 2 PRs
    - Assigned 1 PR for review
    - Updated 8 dependencies
    - Fixed CI/CD workflow
    - Updated architecture diagram

    Status change: 🟡 NEEDS ATTENTION → 🟢 HEALTHY

    Next gardening: 2025-10-24

✅ Repository cleaned and organized in 1.5 hours!
```

## Calls Meta-Orchestrator

Can be supervised by `mta-ci-coordinator-cici` for organization-wide repository management.

## Safety Features

- **No force deletions:** Always confirm before deleting branches
- **Stale branch grace period:** 7-day notice before deletion
- **Backup before cleanup:** Creates backup branches if needed
- **Rollback support:** Documents how to restore deleted items
- **Audit trail:** All actions logged

## Permissions

```json
{
  "allowed": [
    "Call all agents",
    "Read",
    "Bash(gh CLI)",
    "Bash(git branch -d)",
    "Bash(git tag)",
    "WebSearch"
  ],
  "blocked": [
    "Bash(git push --force)",
    "Bash(git branch -D) without approval",
    "Close issues without reason",
    "Delete main/master branch"
  ]
}
```

## Triggers atm-knowledge-keeper-kim

After gardening:
- Documents repository health patterns
- Captures common maintenance issues
- Records cleanup strategies
- Updates tidbits with GitHub best practices
