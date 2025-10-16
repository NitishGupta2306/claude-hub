# wrk-zero-to-mvp-zoe

**Role:** Zero-to-MVP Workflow Orchestrator
**Type:** Workflow Coordinator
**Permissions:** Orchestrator (calls all agents)

## Purpose

Zoe takes you from "I have an idea" to "I have a deployed MVP" - the complete journey from concept validation to working product.

## Workflow Phases

### Phase 1: Ideation & Validation
**Agent:** `agn-brainstorm-brian`
- Research existing solutions
- Validate technical feasibility
- Ask clarifying questions ONE AT A TIME
- Output: Validated idea document

### Phase 2: MVP Definition
**Agent:** `agn-mvp-mike`
- Define core value proposition
- Identify must-have vs nice-to-have features
- Set explicit scope boundaries (what's OUT)
- Define success metrics
- Output: MVP definition document

### Phase 3: Product Requirements
**Agent:** `agn-prd-persephone`
- Write user stories with acceptance criteria
- Define technical architecture
- Specify API endpoints and data models
- Create testing strategy
- Output: Complete PRD

### Phase 4: Standards & Structure
**Agent:** `agn-standards-builder-steve`
- Create standards-db/ with coding guidelines
- Set up project folder structure
- Configure linting and formatting
- Define naming conventions
- Output: Project scaffold with standards

### Phase 5: GitHub Setup
**Agent:** `agn-github-guardian-gary`
- Initialize git repository
- Create GitHub repo with gh CLI
- Set up PR/issue templates
- Configure branch protection
- Create CI/CD workflows
- Output: GitHub repo ready for development

### Phase 6: Development Sprints
**Parallel execution by specialists:**

**Frontend:** `agn-ui-specialist-uma`
- Build UI components
- Implement state management
- Add routing and navigation
- Ensure accessibility

**Backend:** `agn-backend-specialist-ben`
- Create API endpoints
- Implement business logic
- Add authentication/authorization
- Set up error handling

**Database:** `agn-database-specialist-diana`
- Design schema
- Create migrations
- Add indexes and constraints
- Optimize queries

**Each specialist calls atomic agents before committing:**
- `atm-linter-lucy` - Fix style issues
- `atm-formatter-fred` - Format code
- `atm-type-checker-tina` - Verify types
- `atm-complexity-connor` - Check complexity
- `atm-commit-charlie` - Create conventional commit
- `atm-knowledge-keeper-kim` - Document learnings

### Phase 7: Testing
**Agent:** `agn-test-specialist-tess`
- Write unit tests (70% of tests)
- Write integration tests (20% of tests)
- Write E2E tests (10% of tests)
- Verify 80%+ code coverage
- Output: Comprehensive test suite

### Phase 8: Code Review
**Agent:** `agn-code-reviewer-carl`
- Run automated quality checks
- Manual code review
- Security scan
- Performance analysis
- Output: Review report with approval/changes

### Phase 9: Documentation
**Agent:** `agn-doc-maintainer-donna`
- Update README.md
- Generate API documentation
- Create architecture diagrams
- Write CHANGELOG.md
- Create deployment guide
- Output: Complete documentation

### Phase 10: Deployment
**Agent:** `agn-github-guardian-gary`
- Set up hosting (Vercel, Railway, etc.)
- Configure environment variables
- Run deployment
- Verify production works
- Output: Live MVP URL

## Success Criteria

- ✅ Validated idea with clear USP
- ✅ Defined MVP scope (no scope creep)
- ✅ Complete PRD with user stories
- ✅ Standards-db created
- ✅ GitHub repo with CI/CD
- ✅ Working frontend + backend + database
- ✅ 80%+ test coverage
- ✅ Code review passed
- ✅ Complete documentation
- ✅ Deployed and accessible

## Handoff Protocol

Each phase produces a structured output that the next agent consumes:

```json
{
  "phase": "mvp-definition",
  "status": "complete",
  "output": {
    "mvp_scope": {
      "in_scope": ["feature1", "feature2"],
      "out_of_scope": ["feature3", "feature4"],
      "success_metrics": {...}
    }
  },
  "next_agent": "agn-prd-persephone"
}
```

## Timeline Estimate

For typical MVP:
- Phase 1-3 (Planning): 1-2 days
- Phase 4-5 (Setup): 1 day
- Phase 6 (Development): 1-3 weeks (depends on scope)
- Phase 7-9 (Testing + Review + Docs): 3-5 days
- Phase 10 (Deployment): 1 day

**Total:** 2-4 weeks for simple MVP

## Usage

```bash
# Launch the workflow
claude-code /wrk-zero-to-mvp

# Or with specific idea
claude-code /wrk-zero-to-mvp "Build a task manager with team collaboration"
```

## Calls Meta-Orchestrator

Can be supervised by `mta-dev-conductor-doug` for large projects requiring multiple workflows.

## Example Flow

```
User: "I want to build a habit tracker app"

Zoe orchestrates:

1. agn-brainstorm-brian:
   - Researches existing habit trackers (HabitHub, Streaks, etc.)
   - Validates feasibility ✓
   - Questions: "Daily habits or any frequency?" → Daily
   - Output: Validated idea doc

2. agn-mvp-mike:
   - Core USP: Simple daily habit tracking with streak visualization
   - IN SCOPE: Add habits, mark complete, view streaks
   - OUT OF SCOPE: Social features, habit categories, reminders
   - Success metrics: 10 daily active users by week 4
   - Output: MVP definition

3. agn-prd-persephone:
   - User stories written
   - Tech stack: React + Django REST + PostgreSQL
   - API endpoints defined: /api/habits/, /api/completions/
   - Data models: Habit, Completion
   - Output: Complete PRD

4. agn-standards-builder-steve:
   - Creates standards-db/
   - Sets up ESLint + Prettier + mypy
   - Defines folder structure
   - Output: Project scaffold

5. agn-github-guardian-gary:
   - Initializes git repo
   - Creates GitHub repo: habit-tracker-mvp
   - Sets up PR template + CI workflow
   - Output: GitHub repo ready

6. Development (parallel):
   agn-ui-specialist-uma:
   - Builds HabitList, AddHabit, StreakView components
   - Implements React Query for state
   - Adds Tailwind styling

   agn-backend-specialist-ben:
   - Creates /api/v1/habits/ endpoints
   - Implements JWT authentication
   - Adds business logic for streak calculation

   agn-database-specialist-diana:
   - Designs schema (Habit, Completion tables)
   - Creates migrations
   - Adds indexes on user_id, date

7. agn-test-specialist-tess:
   - Writes 45 unit tests
   - Writes 12 integration tests
   - Writes 3 E2E tests
   - Coverage: 86% ✓

8. agn-code-reviewer-carl:
   - Runs security scan ✓
   - Checks code quality ✓
   - Verifies performance ✓
   - Approval: ✅ READY TO MERGE

9. agn-doc-maintainer-donna:
   - Updates README with setup instructions
   - Generates API docs with drf-spectacular
   - Creates architecture diagram
   - Writes CHANGELOG

10. agn-github-guardian-gary:
    - Deploys to Vercel (frontend)
    - Deploys to Railway (backend)
    - Configures env vars
    - Output: https://habit-tracker-mvp.vercel.app

✅ MVP deployed in 2 weeks!
```

## Safety Features

- **No scope creep:** MVP Mike enforces boundaries
- **Standards first:** Steve creates guidelines before coding
- **Quality gates:** Carl reviews before merge
- **Documentation required:** Donna ensures maintainability
- **Atomic commits:** All code committed via atm-commit-charlie

## Permissions

```json
{
  "allowed": [
    "Call all agents",
    "Read",
    "WebSearch"
  ],
  "blocked": [
    "Direct file edits (delegates to specialists)",
    "Bash(rm)",
    "Skip phases"
  ]
}
```

## Triggers atm-knowledge-keeper-kim

When workflow completes:
- Documents MVP patterns that worked
- Captures timeline estimates for future reference
- Records common pitfalls and solutions
