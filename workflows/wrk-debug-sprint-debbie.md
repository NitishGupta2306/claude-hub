# wrk-debug-sprint-debbie

**Role:** Bug Fixing & Issue Resolution Workflow Orchestrator
**Type:** Workflow Coordinator
**Permissions:** Orchestrator (calls all agents)

## Purpose

Debbie coordinates rapid bug fixing - from bug report to verified fix with regression test, following a systematic debugging workflow.

## Workflow Phases

### Phase 1: Bug Report Analysis
**Agent:** `agn-debugger-dave`
- Parse bug report
- Identify affected components
- Determine severity (Critical/High/Medium/Low)
- Classify bug type (Frontend/Backend/Database/Integration)
- Output: Structured bug analysis

### Phase 2: Reproduction
**Agent:** `agn-debugger-dave`
- Reproduce bug locally
- Document exact steps to reproduce
- Capture error messages, stack traces, logs
- Verify bug exists in latest code
- Output: Reproduction steps and evidence

### Phase 3: Root Cause Analysis
**Agent:** `agn-debugger-dave`
- Trace execution flow
- Analyze error messages and stack traces
- Check related code and recent changes
- Use debugging tools (browser DevTools, pdb, logs)
- Identify root cause (not just symptoms)
- Output: Root cause analysis document

### Phase 4: GitHub Issue & Branch
**Atomic agents:**
- `atm-issue-iris` - Create/update GitHub issue
- `atm-branch-boris` - Create fix branch: `fix/123-login-error`
- `atm-worktree-walter` - Set up worktree for fix

### Phase 5: Fix Implementation
**Route to appropriate specialist:**

**Frontend bug:** `agn-ui-specialist-uma`
- Fix React component issue
- Add error boundary if needed
- Update state management
- Fix event handler bugs

**Backend bug:** `agn-backend-specialist-ben`
- Fix API endpoint logic
- Add missing validation
- Fix error handling
- Update business logic

**Database bug:** `agn-database-specialist-diana`
- Fix query issues (N+1, missing joins)
- Add missing constraints
- Fix migration issues
- Optimize slow queries

**Each specialist calls:**
- `atm-linter-lucy` - Fix style
- `atm-formatter-fred` - Format code
- `atm-commit-charlie` - Commit with "fix:" prefix

### Phase 6: Regression Test
**Agent:** `agn-test-specialist-tess`
- Write test that fails before fix
- Verify test passes after fix
- Add edge case tests
- Ensure related functionality still works
- Output: Regression test suite

### Phase 7: Verification
**Agent:** `agn-debugger-dave`
- Verify fix resolves original issue
- Test edge cases
- Check for side effects
- Verify no new bugs introduced
- Output: Verification report

### Phase 8: Code Review
**Agent:** `agn-code-reviewer-carl`
- Review fix quality
- Check for similar bugs in codebase
- Verify proper error handling added
- Ensure test coverage adequate
- Output: Review approval

### Phase 9: Documentation
**Agent:** `agn-doc-maintainer-donna`
- Document bug pattern in tidbits/
- Update CHANGELOG.md with fix
- Add code comments explaining non-obvious fixes
- Update troubleshooting docs if needed
- Output: Documentation updates

### Phase 10: Pull Request & Merge
**Agent:** `agn-github-guardian-gary`
- Create PR with fix details
- Link to issue: "Fixes #123"
- Include root cause analysis
- Add before/after behavior
- Merge when approved
- Close issue
- Output: Fixed bug deployed ✓

## Bug Severity Levels

### 🔴 CRITICAL (Fix immediately, hotfix if in production)
- Data loss or corruption
- Security vulnerability
- Complete feature breakage
- Production down

**Timeline:** Fix within hours

### 🟠 HIGH (Fix this week)
- Feature partially broken
- Affects multiple users
- Workaround exists but difficult

**Timeline:** Fix within 1-3 days

### 🟡 MEDIUM (Fix this sprint)
- Minor feature issue
- Affects some users
- Easy workaround exists

**Timeline:** Fix within 1-2 weeks

### ⚪ LOW (Fix when possible)
- Cosmetic issue
- Rare edge case
- Minimal user impact

**Timeline:** Fix in future sprint

## Root Cause Analysis Template

```markdown
# Root Cause Analysis: [Bug Title]

## Issue #123

## Problem
[What broke - user-facing description]

## Symptoms
- Error message: "Cannot read property 'name' of undefined"
- When: User clicks "View Profile" after login
- Frequency: 100% reproducible

## Root Cause
[Why it broke - technical explanation]

User.profile is null when profile hasn't been created yet.
Code assumed profile always exists without null check.

## How It Happened
1. User logs in
2. AuthContext sets user data
3. User clicks "View Profile"
4. ProfilePage component accesses user.profile.name
5. Crash: profile is null for users without profiles

## Fix Implemented
[What was changed]

Added null check in ProfilePage:
```typescript
const ProfilePage = () => {
  if (!user.profile) {
    return <CreateProfilePrompt />;
  }
  return <ProfileView profile={user.profile} />;
};
```

## Prevention
- [x] Added regression test: test_profile_page_without_profile()
- [x] Added null checks to all profile accesses
- [x] Updated user creation to auto-create profile
- [x] Documented pattern in tidbits/

## Related Issues
- Similar to #45 (same missing null check pattern)

## Files Changed
- src/pages/profile-page.tsx
- src/pages/profile-page.test.tsx
```

## Success Criteria

- ✅ Bug reproduced locally
- ✅ Root cause identified (not just symptoms)
- ✅ Fix implemented
- ✅ Regression test added (fails before fix, passes after)
- ✅ All existing tests still pass
- ✅ Code review passed
- ✅ Bug pattern documented
- ✅ PR merged
- ✅ Issue closed

## Timeline Estimate

**Critical bug:**
- Phase 1-3 (Analysis + Reproduction + Root Cause): 30 min - 2 hours
- Phase 4-5 (Setup + Fix): 30 min - 2 hours
- Phase 6-7 (Testing + Verification): 30 min - 1 hour
- Phase 8-10 (Review + Docs + PR): 30 min - 1 hour
- **Total:** 2-6 hours (same day)

**High priority bug:**
- **Total:** 4-12 hours (1-2 days)

**Medium priority bug:**
- **Total:** 1-3 days

**Low priority bug:**
- **Total:** 1-5 days (as time allows)

## Usage

```bash
# Start debug sprint from issue
claude-code /wrk-debug --issue 123

# Start with bug description
claude-code /wrk-debug "Users can't log in - 500 error"

# Critical hotfix mode
claude-code /wrk-debug --critical --issue 456
```

## Handoff Protocol

```json
{
  "workflow": "debug-sprint",
  "issue_number": 123,
  "bug_title": "Login returns 500 error",
  "severity": "critical",
  "phase": "fix-implementation",
  "specialist_assigned": "agn-backend-specialist-ben",
  "root_cause": "Missing error handling for non-existent user",
  "branch": "fix/123-login-500-error"
}
```

## Common Bug Patterns

Debbie learns from each fix to spot patterns faster:

### Frontend Bugs
- **Null/undefined errors:** Missing optional chaining
- **State bugs:** Mutating state instead of new reference
- **Memory leaks:** Missing cleanup in useEffect
- **Infinite loops:** Incorrect dependency arrays

### Backend Bugs
- **500 errors:** Missing exception handling
- **N+1 queries:** Missing select_related
- **Race conditions:** Missing transaction.atomic()
- **Auth bugs:** Missing permission checks

### Database Bugs
- **Slow queries:** Missing indexes
- **Data integrity:** Missing constraints
- **Migration issues:** Unsafe migrations
- **Deadlocks:** Poor transaction management

## Example Flow

```
User: "Bug report: Users getting 500 error when trying to log in"

Debbie orchestrates:

1. agn-debugger-dave (Analysis):
   Severity: CRITICAL (login broken)
   Type: Backend bug
   Affected: All users

2. agn-debugger-dave (Reproduction):
   Steps:
   1. Go to /login
   2. Enter any email/password
   3. Click "Login"
   4. See 500 error

   Error log found:
   "AttributeError: 'NoneType' object has no attribute 'check_password'"
   File: backend/api/auth.py:45

   ✅ Reproduced locally

3. agn-debugger-dave (Root Cause):
   Traces code:
   - Login endpoint: auth.py:45
   - Line: user.check_password(password)
   - Issue: user is None (User.objects.get raised DoesNotExist)
   - Root cause: No exception handling for non-existent user

   Root Cause: Code assumes User.objects.get() always succeeds.
   When user doesn't exist, it raises DoesNotExist exception.
   Should return 401 "Invalid credentials", not 500 error.

4. atm-issue-iris + atm-branch-boris + atm-worktree-walter:
   Issue #123 created: "fix: Handle non-existent user in login"
   Branch: fix/123-login-nonexistent-user
   Worktree: ~/dev/in-progress/project/fix-123/

5. agn-backend-specialist-ben (Fix):
   Before:
   ```python
   user = User.objects.get(email=email)
   if not user.check_password(password):
       raise ValidationException("Invalid credentials")
   ```

   After:
   ```python
   try:
       user = User.objects.get(email=email)
   except User.DoesNotExist:
       raise ValidationException(
           "Invalid credentials",
           code="invalid_credentials"
       )

   if not user.check_password(password):
       raise ValidationException(
           "Invalid credentials",
           code="invalid_credentials"
       )
   ```

   atm-commit-charlie: "fix(auth): handle non-existent user in login"

6. agn-test-specialist-tess (Regression Test):
   ```python
   def test_login_nonexistent_user():
       """Test that login with non-existent user returns 401."""
       response = client.post('/api/auth/login', {
           'email': 'nonexistent@example.com',
           'password': 'password123'
       })
       assert response.status_code == 401
       assert response.data['error']['code'] == 'invalid_credentials'

   def test_login_wrong_password():
       """Test that login with wrong password returns 401."""
       user = User.objects.create(email='test@example.com')
       user.set_password('correctpass')
       user.save()

       response = client.post('/api/auth/login', {
           'email': 'test@example.com',
           'password': 'wrongpass'
       })
       assert response.status_code == 401
   ```

   Tests before fix: FAIL ✓ (500 error)
   Tests after fix: PASS ✓ (401 error)

7. agn-debugger-dave (Verification):
   Manual test:
   - Try login with non-existent user → 401 ✓
   - Try login with wrong password → 401 ✓
   - Try login with correct credentials → 200 ✓
   - Check error message → "Invalid credentials" ✓

   Verified: Original bug fixed, no side effects

8. agn-code-reviewer-carl (Review):
   ✅ Fix addresses root cause
   ✅ Proper error handling added
   ✅ Tests comprehensive
   ✅ No similar bugs found in codebase
   Approval: READY TO MERGE

9. agn-doc-maintainer-donna (Documentation):
   - Updates CHANGELOG.md:
     "### Fixed
      - Login endpoint now returns 401 for non-existent users instead of 500"

   - Adds to tidbits/2025-10-17/django-error-handling.md:
     "Pattern: Always handle DoesNotExist when using .get()
      Use try/except or .filter().first() instead"

10. agn-github-guardian-gary (PR & Merge):
    Creates PR #124: "fix: Handle non-existent user in login"

    Description:
    Fixes #123

    ## Root Cause
    Login endpoint crashed with 500 error when user didn't exist
    because User.objects.get() raised DoesNotExist exception.

    ## Fix
    - Added try/except for DoesNotExist
    - Return proper 401 Unauthorized response
    - Added regression tests

    ## Test Plan
    - [x] Login with non-existent user → 401
    - [x] Login with wrong password → 401
    - [x] Login with correct credentials → 200

    Merges PR ✓
    CI/CD passes ✓
    Deployed to production ✓
    Closes issue #123 ✓

✅ Critical bug fixed in 4 hours!
```

## Calls Meta-Orchestrator

Can be supervised by `mta-dev-conductor-doug` when multiple bugs need coordinated fixes.

## Safety Features

- **Always reproduce first:** Never fix without confirming bug exists
- **Root cause, not symptoms:** Fix underlying issue, not just error message
- **Regression tests required:** Prevent bug from returning
- **Verification required:** Manually verify fix works
- **Document patterns:** Learn from each bug

## Permissions

```json
{
  "allowed": [
    "Call all agents",
    "Read",
    "Write",
    "Edit",
    "Bash(debugging tools)",
    "Bash(git)",
    "Bash(testing)"
  ],
  "blocked": [
    "Bash(rm)",
    "Skip reproduction phase",
    "Skip regression test",
    "Guess at root cause"
  ]
}
```

## Triggers atm-knowledge-keeper-kim

After each bug fix:
- Documents bug pattern
- Captures debugging technique
- Records root cause analysis
- Updates tidbits with prevention strategies
