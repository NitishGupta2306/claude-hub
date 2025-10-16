# Claude Hub - Global Agent System Summary

**Created:** 2025-10-17
**Status:** Phase 5 of 14 Complete (35% of system built)

## Purpose

Claude Hub is a comprehensive global agent system for software development. It provides specialized AI agents, workflows, and atomic tools that work together to take projects from idea to deployed MVP, modernize legacy codebases, fix bugs systematically, and maintain code quality.

## System Architecture

```
claude_hub/
├── agents/           (13 Specialist Agents) ✅ COMPLETE
├── workflows/        (6 Workflow Orchestrators) ✅ COMPLETE
├── atoms/            (10+ Atomic Agents) ✅ MOSTLY COMPLETE
│   ├── git/          (4 agents)
│   ├── code/         (5 agents)
│   ├── analysis/     (2 agents)
│   └── learning/     (1 agent)
├── meta/             (3 Meta-Orchestrators) ⏳ PENDING
├── scripts/          (Automation Scripts) ⏳ PENDING
├── config/           (Permission Configs) ⏳ PENDING
└── templates/        (Standards & Templates) ⏳ PENDING

dev/
├── in-progress/      (Active projects)
├── archived/         (Completed projects)
├── tidbits/          (Knowledge base) ⏳ PENDING
└── playground/       (Experiments)
```

## Naming Convention

### Prefixes
- `agn-` = Agent (Specialists)
- `wrk-` = Workflow (Orchestrators)
- `atm-` = Atomic (Sub-agents)
- `mta-` = Meta (Top-level orchestrators)

### Name Format
`<prefix>-<name>-<first-letter>`

Examples:
- `agn-brainstorm-brian` (Agent Brainstorm Brian)
- `wrk-zero-to-mvp-zoe` (Workflow Zero-to-MVP Zoe)
- `atm-commit-charlie` (Atomic Commit Charlie)

### File/Folder Conventions
- User level: `snake_case` (claude_hub, dev_archive_2025_10_17)
- Inside repos: `kebab-case` (task-form.tsx, api-views.py)
- Git branches: `type/issue#-description` (feat/123-dark-mode)
- Worktrees: `type-issue#` (feat-123, fix-45)

## 13 Specialist Agents ✅

### 1. agn-brainstorm-brian
- **Role:** Research & Ideation
- **Does:** Validates ideas, researches competition, asks clarifying questions
- **Hands off to:** agn-mvp-mike

### 2. agn-mvp-mike
- **Role:** MVP Definition
- **Does:** Defines scope, sets boundaries, prevents scope creep
- **Hands off to:** agn-prd-persephone

### 3. agn-prd-persephone
- **Role:** Product Requirements
- **Does:** Writes user stories, defines technical specs, creates acceptance criteria
- **Hands off to:** agn-standards-builder-steve

### 4. agn-standards-builder-steve
- **Role:** Standards & Project Structure
- **Does:** Creates standards-db/, sets up linting/formatting, defines conventions
- **Hands off to:** agn-github-guardian-gary

### 5. agn-github-guardian-gary
- **Role:** GitHub Repository Setup
- **Does:** Initializes repo, sets up CI/CD, creates templates, manages releases
- **Hands off to:** Development specialists

### 6. agn-recommendations-robert
- **Role:** Codebase Analysis & Task Routing
- **Does:** Analyzes code, identifies improvements, routes tasks to specialists
- **Creates:** Prioritized roadmaps

### 7. agn-ui-specialist-uma
- **Role:** Frontend Development
- **Does:** Builds React components, implements state management, ensures accessibility
- **Calls:** atm-linter-lucy, atm-formatter-fred, atm-type-checker-tina, atm-commit-charlie

### 8. agn-backend-specialist-ben
- **Role:** Backend Development
- **Does:** Creates API endpoints, implements business logic, adds validation
- **Calls:** Atomic agents before committing

### 9. agn-database-specialist-diana
- **Role:** Database & Data Architecture
- **Does:** Designs schemas, creates migrations, adds indexes, optimizes queries
- **Specializes in:** Safe migrations, N+1 query fixes

### 10. agn-test-specialist-tess
- **Role:** Testing Strategy & Implementation
- **Does:** Writes unit/integration/E2E tests, ensures 80%+ coverage
- **Testing Pyramid:** 70% unit, 20% integration, 10% E2E

### 11. agn-code-reviewer-carl
- **Role:** Code Quality & Security Review
- **Does:** Reviews code, runs security scans, verifies standards, blocks merges if critical issues
- **Calls:** All quality atomic agents

### 12. agn-debugger-dave
- **Role:** Debugging & Issue Resolution
- **Does:** Reproduces bugs, finds root causes, implements fixes, adds regression tests
- **Triggers:** atm-knowledge-keeper-kim to document patterns

### 13. agn-doc-maintainer-donna
- **Role:** Documentation Maintenance
- **Does:** Updates README, generates API docs, creates diagrams, maintains CHANGELOG
- **Tools:** drf-spectacular, Mermaid diagrams

## 6 Workflow Orchestrators ✅

### 1. wrk-zero-to-mvp-zoe
- **Role:** Idea to Deployed MVP
- **Phases:** 10 phases from ideation to deployment
- **Timeline:** 2-4 weeks for simple MVP
- **Coordinates:** All specialist agents

### 2. wrk-feature-flow-felix
- **Role:** Feature Development
- **Phases:** GitHub issue → branch → development → testing → review → PR → merge
- **Timeline:** 1-5 days per feature
- **Supports:** Parallel development with worktrees

### 3. wrk-legacy-modernize-leo
- **Role:** Legacy Codebase Modernization
- **Phases:** Analysis → security → database → backend → frontend → tests → performance → docs → CI/CD
- **Timeline:** 6-10 weeks complete modernization
- **Prioritizes:** Security first, then performance, then tests

### 4. wrk-debug-sprint-debbie
- **Role:** Bug Fixing
- **Phases:** Reproduction → root cause → fix → regression test → verification → PR
- **Timeline:** 2-6 hours (critical), 1-5 days (low priority)
- **Documents:** Every bug pattern in tidbits/

### 5. wrk-quality-pass-quinn
- **Role:** Pre-Merge Quality Checks
- **Phases:** Linting → formatting → type check → security → performance → tests → review
- **Timeline:** 30-60 minutes full pass
- **Quality Gate:** PASS/FAIL decision with blockers

### 6. wrk-github-gardener-greta
- **Role:** Repository Maintenance
- **Phases:** Health check → issues → branches → PRs → releases → docs → dependencies → CI/CD
- **Timeline:** 1.5-2.5 hours weekly, 1 day monthly deep clean
- **Automates:** Branch cleanup, issue triage, dependency updates

## Atomic Agents (10+ built) ✅

### Git Atoms (4)
1. **atm-issue-iris:** GitHub issue management (create, label, close, fetch)
2. **atm-branch-boris:** Branch management (create, delete, list stale, naming convention)
3. **atm-commit-charlie:** Conventional commits (format, validate, Co-Authored-By)
4. **atm-worktree-walter:** Worktree management (parallel development, no branch switching)

### Code Quality Atoms (5)
1. **atm-linter-lucy:** Linting (ESLint, ruff, auto-fix)
2. **atm-formatter-fred:** Formatting (Prettier, Black, consistent style)
3. **atm-type-checker-tina:** Type checking (TypeScript tsc, Python mypy)
4. **atm-security-scanner-sam:** Security scanning (secrets, vulnerabilities, dependencies)
5. **atm-duplicate-detector:** (Planned - finds code duplication)

### Analysis Atoms (2)
1. **atm-complexity-connor:** Complexity analysis (cyclomatic complexity, long functions)
2. **atm-performance-penny:** Performance profiling (response times, N+1 queries, bundle size)

### Learning Atoms (1)
1. **atm-knowledge-keeper-kim:** Knowledge capture (tidbits/, patterns, debugging techniques)

### Additional Atoms (Planned)
- atm-bundle-analyzer-bella (frontend bundle analysis)
- atm-coverage-atom (test coverage reports)
- atm-deletion-manager-danny (safe file deletion via ai-deletions/)
- atm-tag-manager-tammy (macOS Finder tags)

## Key Design Principles

### 1. Atomic Design
- Small, focused agents
- Single responsibility
- Composable
- Reusable across workflows

### 2. Structured Handoffs
- JSON format, not free text
- Clear input/output contracts
- Traceable workflow

### 3. Safety Features
- No file deletion (use ai-deletions/ folder)
- Git worktrees for parallel work
- Quality gates before merge
- Rollback documentation

### 4. Learning System
- atm-knowledge-keeper-kim captures all learnings
- tidbits/ organized by date
- Searchable knowledge base
- Knowledge compounds over time

### 5. Standards Enforcement
- standards-db/ created first
- All code goes through quality checks
- Conventional commits required
- Branch naming enforced

## Git Workflow

### Branch Naming
```
<type>/<issue-number>-<description>

Examples:
feat/123-dark-mode
fix/45-login-error
docs/67-api-documentation
```

### Conventional Commits
```
<type>(<scope>): <subject>

<body>

Closes #<issue>

Co-Authored-By: Claude <noreply@anthropic.com>

Examples:
feat(auth): add password reset functionality
fix(api): handle null user profile in login
docs: update README with authentication guide
```

### Worktree Workflow
```
Main repo: ~/dev/in-progress/my-app/ (main branch)
Worktree 1: ~/dev/in-progress/my-app/feat-123/ (feat/123-dark-mode)
Worktree 2: ~/dev/in-progress/my-app/fix-45/ (fix/45-login-bug)

No branch switching, no conflicts, parallel work!
```

## macOS Finder Tags (Planned)

### Status Tags
- 🟢 active (Green) - Currently working on
- 🔵 deployed (Blue) - Live in production
- 🟡 paused (Yellow) - Temporarily on hold
- ⚪ archived (Gray) - Completed

### Project Type Tags
- 🟣 personal-project (Purple)
- 🟠 freelance (Orange)
- 🔴 client-work (Red)

### Special Tags
- 🟤 learning (Brown) - Learning projects
- 🟡 mvp (Gold) - MVP stage
- ⚫ confidential (Black) - Sensitive data

## Quality Standards

### Test Coverage
- Overall: 80%+
- Critical paths: 100% (auth, payments, data mutations)
- New code: 80%+

### Code Quality
- Functions < 20 lines (prefer)
- Cyclomatic complexity < 10
- No code duplication
- Type safe (TypeScript, mypy)

### Security
- No hardcoded secrets
- Input validation on all endpoints
- SQL injection prevention (ORM)
- XSS prevention
- Dependencies up to date

### Performance
- API response < 500ms
- No N+1 queries
- Database indexes on foreign keys
- Frontend virtualization for lists >100 items
- Bundle size optimized

## Still To Build (Phases 6-14)

### Phase 6: Meta-Orchestrators (3)
- mta-quality-quinn
- mta-dev-conductor-doug
- mta-ci-coordinator-cici

### Phase 7: Automation Scripts (7)
- launch_multi_agent.sh (tmux launcher)
- setup_worktree.sh
- create_issue_and_branch.sh
- visual_feedback.sh
- tidbits_indexer.sh
- apply_tags.sh
- migrate_project.sh

### Phase 8: macOS Finder Tags Setup

### Phase 9: Permission Configs
- agent_permissions.json
- global_settings.json

### Phase 10: Learning System (tidbits)
- Initialize structure
- Create first tidbits
- Set up indexing

### Phase 11: Templates
- standards_db template
- project_structure template
- github_templates

### Phase 12: Initialize Git Repo
- Git init claude_hub
- Initial commit
- .gitignore

### Phase 13: Claude Code Integration
- Symlinks to ~/.claude/commands
- Slash command setup

### Phase 14: Test & Verify System
- Test workflows end-to-end
- Verify agent coordination
- Document usage

## Usage Examples

### Start New MVP
```bash
claude-code /wrk-zero-to-mvp "Build a habit tracker app"
```

### Add Feature to Existing Project
```bash
claude-code /wrk-feature "Add CSV export to reports"
```

### Modernize Legacy Code
```bash
cd ~/dev/in-progress/legacy-app
claude-code /wrk-legacy-modernize
```

### Fix Bug
```bash
claude-code /wrk-debug --issue 123
```

### Run Quality Checks
```bash
claude-code /wrk-quality-pass
```

### Weekly Repo Cleanup
```bash
claude-code /wrk-github-gardener
```

## Success Metrics

### Completed (Phases 1-5)
- ✅ 13 specialist agents
- ✅ 6 workflow orchestrators
- ✅ 10+ atomic agents
- ✅ Directory structure
- ✅ Naming conventions defined

### In Progress (Phase 5)
- ⏳ Additional atomic agents
- ⏳ Documentation refinement

### Pending (Phases 6-14)
- ⏳ Meta-orchestrators
- ⏳ Automation scripts
- ⏳ Finder tags
- ⏳ Permission configs
- ⏳ tidbits system
- ⏳ Templates
- ⏳ Git repo
- ⏳ Claude Code integration
- ⏳ System testing

## Estimated Timeline

- **Phase 1-5 (Complete):** 2-3 days
- **Phase 6-9 (In Progress):** 1-2 days
- **Phase 10-14 (Pending):** 2-3 days
- **Total System:** 5-8 days

**Current Progress:** ~35% complete

## Benefits

1. **Consistency:** All projects follow same standards
2. **Quality:** Automated quality checks before merge
3. **Knowledge:** tidbits/ captures all learnings
4. **Speed:** Workflows automate repetitive tasks
5. **Safety:** No deletions, worktrees for parallel work
6. **Scalability:** Works for personal projects to client work

## Next Steps

1. Complete remaining atomic agents
2. Build 3 meta-orchestrators
3. Create automation scripts
4. Set up macOS Finder tags
5. Initialize tidbits system
6. Test end-to-end workflows

---

**This is a living document. Updated as system evolves.**
