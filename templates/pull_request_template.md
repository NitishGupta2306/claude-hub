# Pull Request Template

Save as `.github/PULL_REQUEST_TEMPLATE.md` in your project repository.

```markdown
## Summary

<!-- Brief description of changes (1-3 sentences) -->

Closes #<!-- issue number -->

## Changes

<!-- What was changed? -->

-
-
-

## Type of Change

<!-- Mark relevant option with "x" -->

- [ ] 🐛 Bug fix (non-breaking change that fixes an issue)
- [ ] ✨ New feature (non-breaking change that adds functionality)
- [ ] 💥 Breaking change (fix or feature that causes existing functionality to not work as expected)
- [ ] 📝 Documentation update
- [ ] 🎨 Code refactoring (no functional changes)
- [ ] ⚡ Performance improvement
- [ ] ✅ Test coverage improvement

## Test Plan

<!-- How did you test this? -->

- [ ] Unit tests added/updated
- [ ] Integration tests added/updated
- [ ] E2E tests added/updated
- [ ] Manual testing completed

### Manual Testing Steps

1.
2.
3.

## Screenshots/Videos

<!-- If UI changes, add screenshots or videos -->

## Checklist

- [ ] Code follows project style guidelines
- [ ] Self-review of code completed
- [ ] Comments added for complex code
- [ ] Documentation updated (README, API docs, etc.)
- [ ] No new warnings or errors
- [ ] Tests added and passing
- [ ] Test coverage meets targets (80%+)
- [ ] Breaking changes documented
- [ ] CHANGELOG.md updated (if applicable)

## Performance Impact

<!-- Any performance considerations? -->

- [ ] No performance impact
- [ ] Performance improved
- [ ] Performance impact documented

## Security Considerations

<!-- Any security implications? -->

- [ ] No security impact
- [ ] Security review completed
- [ ] No hardcoded secrets added

## Dependencies

<!-- Does this PR depend on other PRs? -->

- [ ] No dependencies
- [ ] Depends on: #<!-- PR number -->

## Rollback Plan

<!-- How to rollback if issues arise in production? -->

## Deployment Notes

<!-- Any special deployment considerations? -->

- [ ] No special deployment steps
- [ ] Database migrations included
- [ ] Environment variables added (documented in .env.example)
- [ ] Third-party service configuration needed

## Reviewer Notes

<!-- Anything reviewers should pay special attention to? -->

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)

Co-Authored-By: Claude <noreply@anthropic.com>
```

## Usage

When **agn-github-guardian-gary** sets up a repository, this template is added to `.github/PULL_REQUEST_TEMPLATE.md`.

Every PR created will automatically use this template, ensuring consistent, thorough PR descriptions.

## Benefits

1. **Completeness**: Forces author to think through all aspects
2. **Review efficiency**: Reviewers know what to look for
3. **Documentation**: PRs become searchable documentation
4. **Quality**: Catches missing tests, docs, security issues
5. **Deployment safety**: Rollback plans and deployment notes included

## Customization

Projects can customize by:
- Adding project-specific checklist items
- Removing irrelevant sections
- Adding deployment-specific fields
- Including design review links
