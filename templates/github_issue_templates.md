# GitHub Issue Templates

Save these in `.github/ISSUE_TEMPLATE/` in your project repository.

## Bug Report Template

**File:** `.github/ISSUE_TEMPLATE/bug_report.md`

```markdown
---
name: Bug Report
about: Report a bug to help us improve
title: '[BUG] '
labels: bug, needs-triage
assignees: ''
---

## Bug Description

<!-- Clear, concise description of the bug -->

## Steps to Reproduce

1. Go to '...'
2. Click on '...'
3. Scroll down to '...'
4. See error

## Expected Behavior

<!-- What should happen? -->

## Actual Behavior

<!-- What actually happens? -->

## Screenshots/Videos

<!-- If applicable, add screenshots or videos -->

## Environment

- **Browser:** <!-- e.g., Chrome 120, Safari 17 -->
- **OS:** <!-- e.g., macOS 14, Windows 11, iOS 17 -->
- **Device:** <!-- e.g., Desktop, iPhone 14 -->
- **App Version:** <!-- e.g., v2.3.1 -->
- **User Role:** <!-- e.g., Admin, Regular User, Guest -->

## Error Messages

```
<!-- Paste error messages or stack traces here -->
```

## Console Logs

```
<!-- Paste browser console logs if relevant -->
```

## Reproducibility

- [ ] Always reproducible
- [ ] Sometimes reproducible
- [ ] Rarely reproducible

## Severity

- [ ] 🔴 Critical (blocks core functionality)
- [ ] 🟠 High (significant impact, workaround exists)
- [ ] 🟡 Medium (minor impact)
- [ ] ⚪ Low (cosmetic issue)

## Additional Context

<!-- Any other relevant information -->

---

**Related Issues:** #<!-- issue number -->
```

## Feature Request Template

**File:** `.github/ISSUE_TEMPLATE/feature_request.md`

```markdown
---
name: Feature Request
about: Suggest a new feature
title: '[FEATURE] '
labels: feature, needs-triage
assignees: ''
---

## Feature Description

<!-- Clear, concise description of the feature -->

## Problem It Solves

<!-- What problem does this feature solve? -->

## Proposed Solution

<!-- How would you like this feature to work? -->

## Alternative Solutions

<!-- Have you considered any alternative solutions? -->

## User Story

**As a** [type of user]
**I want** [action]
**So that** [benefit]

## Acceptance Criteria

- [ ] Criterion 1
- [ ] Criterion 2
- [ ] Criterion 3

## Mockups/Examples

<!-- Add mockups, wireframes, or examples from other apps -->

## Technical Considerations

<!-- Any technical challenges or considerations? -->

## Priority

- [ ] 🔴 Critical (must have for next release)
- [ ] 🟠 High (important for user experience)
- [ ] 🟡 Medium (nice to have)
- [ ] ⚪ Low (future consideration)

## Impact

**Users Affected:** <!-- How many users would benefit? -->
**Business Value:** <!-- What's the business impact? -->

## Additional Context

<!-- Any other relevant information -->

---

**Related Issues:** #<!-- issue number -->
```

## Documentation Request Template

**File:** `.github/ISSUE_TEMPLATE/documentation.md`

```markdown
---
name: Documentation Request
about: Suggest documentation improvements
title: '[DOCS] '
labels: documentation
assignees: ''
---

## Documentation Issue

<!-- What documentation is missing, incorrect, or unclear? -->

## Location

<!-- Where should this documentation exist? -->

- [ ] README.md
- [ ] API documentation
- [ ] Code comments
- [ ] Wiki
- [ ] Tutorial/Guide
- [ ] Other: <!-- specify -->

## Proposed Content

<!-- What should the documentation include? -->

## Target Audience

<!-- Who is this documentation for? -->

- [ ] End users
- [ ] Developers
- [ ] DevOps/Sysadmins
- [ ] Contributors
- [ ] Other: <!-- specify -->

## Additional Context

<!-- Any examples or references? -->
```

## Performance Issue Template

**File:** `.github/ISSUE_TEMPLATE/performance.md`

```markdown
---
name: Performance Issue
about: Report performance problems
title: '[PERF] '
labels: performance, needs-triage
assignees: ''
---

## Performance Issue

<!-- Describe the performance problem -->

## Location

<!-- Where does the performance issue occur? -->

- **Page/Component:** <!-- e.g., Dashboard, Reports page -->
- **Endpoint:** <!-- e.g., /api/v1/reports -->

## Current Performance

<!-- Metrics showing current performance -->

- **Load time:** <!-- e.g., 3.2s -->
- **Response time:** <!-- e.g., 2.5s -->
- **Database queries:** <!-- e.g., 45 queries -->
- **Bundle size:** <!-- e.g., 890KB -->

## Expected Performance

<!-- What would acceptable performance be? -->

- **Load time:** <!-- e.g., <1s -->
- **Response time:** <!-- e.g., <500ms -->

## Steps to Reproduce

1.
2.
3.

## Environment

- **Browser:** <!-- if frontend -->
- **Network:** <!-- e.g., Fast 3G, WiFi -->
- **Load:** <!-- e.g., 100 concurrent users -->

## Profiling Data

<!-- Add performance profiling data if available -->

```
<!-- Paste profiling output here -->
```

## Potential Causes

<!-- Any ideas on what might be causing this? -->

- [ ] N+1 queries
- [ ] Missing database indexes
- [ ] Large bundle size
- [ ] Unoptimized images
- [ ] Missing caching
- [ ] Memory leaks
- [ ] Other: <!-- specify -->

## Impact

**Users Affected:** <!-- How many users experience this? -->
**Frequency:** <!-- How often does this occur? -->

---

**Related Issues:** #<!-- issue number -->
```

## Usage

When **agn-github-guardian-gary** initializes a repository, these templates are created in `.github/ISSUE_TEMPLATE/`.

GitHub automatically detects them and shows a menu when users create issues:

```
Choose issue type:
• 🐛 Bug Report
• ✨ Feature Request
• 📝 Documentation Request
• ⚡ Performance Issue
```

## Benefits

1. **Consistent reporting**: All issues follow same format
2. **Complete information**: Templates prompt for all necessary details
3. **Faster triage**: **atm-issue-iris** can automatically label based on template
4. **Better debugging**: Structured bug reports speed up fixes
5. **Clear requirements**: Feature requests have acceptance criteria

## Automation

**atm-issue-iris** can auto-label based on template:
- Bug Report → `bug`, `needs-triage`
- Feature Request → `feature`, `enhancement`
- Documentation → `documentation`
- Performance → `performance`, `needs-triage`

And auto-assign based on component:
- Frontend issues → **agn-ui-specialist-uma**
- Backend issues → **agn-backend-specialist-ben**
- Database issues → **agn-database-specialist-diana**
- Documentation → **agn-doc-maintainer-donna**

## Customization

Projects can add custom templates:
- **Security Issue** (for responsible disclosure)
- **Refactoring Request** (for technical debt)
- **Design Review** (for UI/UX feedback)
- **Integration Request** (for third-party integrations)
