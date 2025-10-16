# standards-db Template

This template is used by **agn-standards-builder-steve** to create project-specific coding standards.

## Directory Structure

```
standards-db/
├── global-standards/
│   ├── naming-conventions.md
│   ├── git-workflow.md
│   ├── code-review-guidelines.md
│   └── security-practices.md
├── frontend-standards/
│   ├── component-structure.md
│   ├── state-management.md
│   ├── styling-conventions.md
│   └── testing-practices.md
├── backend-standards/
│   ├── api-design.md
│   ├── error-handling.md
│   ├── database-patterns.md
│   └── authentication.md
└── database-standards/
    ├── schema-design.md
    ├── migration-patterns.md
    └── query-optimization.md
```

## File Templates

### global-standards/naming-conventions.md

\`\`\`markdown
# Naming Conventions

## Files and Directories

### Frontend
- Components: PascalCase (TaskForm.tsx, UserProfile.tsx)
- Utilities: camelCase (formatDate.ts, validateEmail.ts)
- Styles: kebab-case (task-form.css, user-profile.module.css)
- Tests: Same as source + .test (TaskForm.test.tsx)

### Backend
- Modules: snake_case (task_service.py, user_repository.py)
- Classes: PascalCase (TaskService, UserRepository)
- Functions: snake_case (get_user, create_task)
- Tests: test_ prefix (test_task_service.py)

## Variables

### JavaScript/TypeScript
\`\`\`typescript
// Constants: UPPER_SNAKE_CASE
const MAX_RETRY_COUNT = 3;
const API_BASE_URL = 'https://api.example.com';

// Variables: camelCase
const userName = 'John';
const isAuthenticated = true;

// Functions: camelCase
function getUserById(id: string) { }

// Classes: PascalCase
class TaskManager { }

// Private properties: _ prefix
class Service {
  private _apiKey: string;
}

// Types/Interfaces: PascalCase
interface User { }
type TaskStatus = 'pending' | 'completed';
\`\`\`

### Python
\`\`\`python
# Constants: UPPER_SNAKE_CASE
MAX_RETRY_COUNT = 3
API_BASE_URL = 'https://api.example.com'

# Variables: snake_case
user_name = 'John'
is_authenticated = True

# Functions: snake_case
def get_user_by_id(user_id: str):
    pass

# Classes: PascalCase
class TaskManager:
    pass

# Private: _ prefix
class Service:
    def __init__(self):
        self._api_key = ''
\`\`\`

## Git Branches

Format: `<type>/<issue-number>-<description>`

Examples:
- feat/123-dark-mode
- fix/45-login-error
- docs/67-api-documentation
\`\`\`

### global-standards/git-workflow.md

\`\`\`markdown
# Git Workflow

## Branch Strategy

- **main**: Production-ready code
- **Feature branches**: feat/123-description
- **Bug fix branches**: fix/45-description
- **Documentation**: docs/67-description

## Commit Messages

Follow Conventional Commits:

\`\`\`
<type>(<scope>): <subject>

<body>

<footer>
\`\`\`

Types: feat, fix, docs, style, refactor, perf, test, chore

Example:
\`\`\`
feat(auth): add password reset functionality

Implements password reset via email token.
Token expires after 1 hour.

Closes #123
\`\`\`

## Pull Request Process

1. Create feature branch
2. Make changes
3. Run tests locally
4. Push to remote
5. Create PR with template
6. Wait for CI to pass
7. Request review
8. Address feedback
9. Merge when approved
\`\`\`

### frontend-standards/component-structure.md

\`\`\`markdown
# Component Structure

## File Organization

\`\`\`
src/components/
├── TaskForm/
│   ├── TaskForm.tsx          ← Component
│   ├── TaskForm.test.tsx     ← Tests
│   ├── TaskForm.module.css   ← Styles
│   └── index.ts              ← Barrel export
\`\`\`

## Component Template

\`\`\`typescript
import React, { useState } from 'react';
import styles from './TaskForm.module.css';

interface TaskFormProps {
  onSubmit: (data: TaskData) => void;
  initialData?: TaskData;
}

export function TaskForm({ onSubmit, initialData }: TaskFormProps) {
  const [title, setTitle] = useState(initialData?.title ?? '');

  const handleSubmit = (e: React.FormEvent) => {
    e.preventDefault();
    onSubmit({ title });
  };

  return (
    <form onSubmit={handleSubmit} className={styles.form}>
      <input
        type="text"
        value={title}
        onChange={(e) => setTitle(e.target.value)}
        className={styles.input}
      />
      <button type="submit" className={styles.button}>
        Submit
      </button>
    </form>
  );
}
\`\`\`

## Best Practices

- Keep components small (<200 lines)
- Extract logic to custom hooks
- Use proper TypeScript types
- Add prop-types or TypeScript interfaces
- Include tests
\`\`\`

### backend-standards/api-design.md

\`\`\`markdown
# API Design

## RESTful Conventions

### Endpoints

\`\`\`
GET    /api/v1/tasks          → List all tasks
GET    /api/v1/tasks/:id      → Get specific task
POST   /api/v1/tasks          → Create task
PATCH  /api/v1/tasks/:id      → Update task
DELETE /api/v1/tasks/:id      → Delete task
\`\`\`

### Response Format

Success:
\`\`\`json
{
  "success": true,
  "data": {
    "id": "123",
    "title": "Task title",
    "status": "pending"
  }
}
\`\`\`

Error:
\`\`\`json
{
  "success": false,
  "error": {
    "code": "validation_error",
    "message": "Title is required",
    "details": {
      "title": ["This field is required"]
    }
  }
}
\`\`\`

## Django REST Framework Example

\`\`\`python
from rest_framework import status
from rest_framework.decorators import api_view
from rest_framework.response import Response

@api_view(['POST'])
def create_task(request):
    title = request.data.get('title')

    if not title:
        return Response({
            'success': False,
            'error': {
                'code': 'validation_error',
                'message': 'Title is required',
                'details': {'title': ['This field is required']}
            }
        }, status=status.HTTP_400_BAD_REQUEST)

    task = Task.objects.create(title=title, user=request.user)

    return Response({
        'success': True,
        'data': {
            'id': task.id,
            'title': task.title,
            'status': task.status
        }
    }, status=status.HTTP_201_CREATED)
\`\`\`
\`\`\`

### database-standards/migration-patterns.md

\`\`\`markdown
# Migration Patterns

## Safe Migration Strategy

### Adding Required Field (3-step process)

**Step 1: Add nullable field**
\`\`\`python
class Migration(migrations.Migration):
    operations = [
        migrations.AddField(
            model_name='user',
            name='email_verified',
            field=models.BooleanField(null=True),
        ),
    ]
\`\`\`

**Step 2: Populate data (separate deployment)**
\`\`\`python
class Migration(migrations.Migration):
    def set_defaults(apps, schema_editor):
        User = apps.get_model('users', 'User')
        User.objects.all().update(email_verified=False)

    operations = [
        migrations.RunPython(set_defaults),
    ]
\`\`\`

**Step 3: Make NOT NULL (separate deployment)**
\`\`\`python
class Migration(migrations.Migration):
    operations = [
        migrations.AlterField(
            model_name='user',
            name='email_verified',
            field=models.BooleanField(default=False),
        ),
    ]
\`\`\`

## Testing Migrations

Always test on production-like data:
\`\`\`bash
# Backup database
pg_dump mydb > backup.sql

# Apply migration
python manage.py migrate

# Test application
# If issues: rollback
python manage.py migrate myapp previous_migration_name
\`\`\`
\`\`\`

## Usage

When agn-standards-builder-steve is called for a new project:

1. Creates `standards-db/` directory
2. Copies relevant templates
3. Customizes for project tech stack
4. Sets up linting/formatting configs
5. Documents project-specific patterns

This ensures every project has clear, consistent standards from day one.
