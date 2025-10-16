# Project Initialization Template

This template is used by **wrk-zero-to-mvp-zoe** to initialize new projects with consistent structure.

## Directory Structure Template

### Full-Stack Project (React + Django)

```
project-name/
├── .github/
│   ├── workflows/
│   │   ├── ci.yml
│   │   ├── deploy-staging.yml
│   │   └── deploy-production.yml
│   ├── ISSUE_TEMPLATE/
│   │   ├── bug_report.md
│   │   ├── feature_request.md
│   │   └── documentation.md
│   ├── PULL_REQUEST_TEMPLATE.md
│   └── CODEOWNERS
├── frontend/
│   ├── public/
│   ├── src/
│   │   ├── components/
│   │   ├── pages/
│   │   ├── lib/
│   │   ├── hooks/
│   │   ├── types/
│   │   ├── styles/
│   │   ├── App.tsx
│   │   └── main.tsx
│   ├── package.json
│   ├── tsconfig.json
│   ├── vite.config.ts
│   └── .eslintrc.json
├── backend/
│   ├── api/
│   │   ├── models.py
│   │   ├── views.py
│   │   ├── serializers.py
│   │   ├── urls.py
│   │   └── tests/
│   ├── config/
│   │   ├── settings.py
│   │   ├── urls.py
│   │   └── wsgi.py
│   ├── manage.py
│   ├── requirements.txt
│   └── pyproject.toml
├── standards-db/
│   ├── global-standards/
│   ├── frontend-standards/
│   ├── backend-standards/
│   └── database-standards/
├── docs/
│   ├── architecture.md
│   ├── api.md
│   └── deployment.md
├── .gitignore
├── .env.example
├── README.md
├── CHANGELOG.md
├── LICENSE
└── docker-compose.yml
```

## Essential Configuration Files

### .gitignore

```gitignore
# Dependencies
node_modules/
__pycache__/
*.pyc
.Python
env/
venv/

# Build outputs
dist/
build/
*.egg-info/

# Environment
.env
.env.local

# IDE
.vscode/
.idea/
*.swp

# OS
.DS_Store
Thumbs.db

# Testing
coverage/
.pytest_cache/
.coverage

# Logs
*.log
logs/

# Database
*.db
*.sqlite3

# Claude Hub
context-claude-*/
ai-deletions/
```

### .env.example

```bash
# Backend
DATABASE_URL=postgresql://user:password@localhost:5432/dbname
SECRET_KEY=your-secret-key-here
DEBUG=False
ALLOWED_HOSTS=localhost,127.0.0.1

# Frontend
VITE_API_URL=http://localhost:8000/api/v1

# Third-party Services
STRIPE_SECRET_KEY=sk_test_...
SENDGRID_API_KEY=SG...

# JWT
JWT_SECRET_KEY=your-jwt-secret
JWT_EXPIRATION_HOURS=24

# Redis
REDIS_URL=redis://localhost:6379/0
```

### README.md Template

```markdown
# Project Name

Brief description of the project (1-2 sentences).

## Features

- Feature 1
- Feature 2
- Feature 3

## Tech Stack

**Frontend:**
- React 18
- TypeScript
- Vite
- TailwindCSS

**Backend:**
- Django 4.2
- Django REST Framework
- PostgreSQL
- Redis

## Getting Started

### Prerequisites

- Node.js 18+
- Python 3.11+
- PostgreSQL 15+
- Redis (optional)

### Installation

1. **Clone the repository**
   \`\`\`bash
   git clone https://github.com/username/project-name.git
   cd project-name
   \`\`\`

2. **Backend setup**
   \`\`\`bash
   cd backend
   python -m venv venv
   source venv/bin/activate  # On Windows: venv\\Scripts\\activate
   pip install -r requirements.txt
   cp ../.env.example .env  # Edit with your values
   python manage.py migrate
   python manage.py createsuperuser
   python manage.py runserver
   \`\`\`

3. **Frontend setup**
   \`\`\`bash
   cd frontend
   npm install
   cp ../.env.example .env  # Edit with your values
   npm run dev
   \`\`\`

4. **Access the application**
   - Frontend: http://localhost:5173
   - Backend API: http://localhost:8000/api/v1
   - Admin: http://localhost:8000/admin

## Development

### Running Tests

**Frontend:**
\`\`\`bash
cd frontend
npm test
npm run test:coverage
\`\`\`

**Backend:**
\`\`\`bash
cd backend
pytest
pytest --cov
\`\`\`

### Code Quality

**Linting:**
\`\`\`bash
# Frontend
npm run lint
npm run lint:fix

# Backend
ruff check .
ruff check . --fix
\`\`\`

**Formatting:**
\`\`\`bash
# Frontend
npm run format

# Backend
black .
\`\`\`

**Type Checking:**
\`\`\`bash
# Frontend
npm run type-check

# Backend
mypy .
\`\`\`

## API Documentation

API docs available at: http://localhost:8000/api/docs/

Auto-generated with drf-spectacular.

## Deployment

See [docs/deployment.md](docs/deployment.md) for deployment instructions.

**Quick deploy:**
- **Frontend:** Vercel
- **Backend:** Railway
- **Database:** Supabase

## Contributing

1. Fork the repository
2. Create feature branch: \`git checkout -b feat/123-my-feature\`
3. Make changes and add tests
4. Commit: \`git commit -m "feat: add my feature"\`
5. Push: \`git push origin feat/123-my-feature\`
6. Create Pull Request

See [CONTRIBUTING.md](CONTRIBUTING.md) for details.

## License

[MIT License](LICENSE)

## Contact

- **Author:** Your Name
- **Email:** your.email@example.com
- **GitHub:** [@username](https://github.com/username)

---

🤖 Generated with [Claude Code](https://claude.com/claude-code)
```

### CHANGELOG.md Template

```markdown
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Initial project setup
- Basic authentication system
- User management

### Changed

### Deprecated

### Removed

### Fixed

### Security

## [0.1.0] - 2025-10-17

### Added
- Initial MVP release
- User authentication (login/logout)
- Basic CRUD operations
- API documentation

[Unreleased]: https://github.com/username/project/compare/v0.1.0...HEAD
[0.1.0]: https://github.com/username/project/releases/tag/v0.1.0
```

### package.json Template

```json
{
  "name": "project-name-frontend",
  "version": "0.1.0",
  "private": true,
  "type": "module",
  "scripts": {
    "dev": "vite",
    "build": "tsc && vite build",
    "preview": "vite preview",
    "test": "vitest",
    "test:coverage": "vitest --coverage",
    "lint": "eslint . --ext ts,tsx",
    "lint:fix": "eslint . --ext ts,tsx --fix",
    "format": "prettier --write \"src/**/*.{ts,tsx,css}\"",
    "type-check": "tsc --noEmit"
  },
  "dependencies": {
    "react": "^18.2.0",
    "react-dom": "^18.2.0",
    "react-router-dom": "^6.20.0"
  },
  "devDependencies": {
    "@types/react": "^18.2.0",
    "@types/react-dom": "^18.2.0",
    "@typescript-eslint/eslint-plugin": "^6.0.0",
    "@typescript-eslint/parser": "^6.0.0",
    "@vitejs/plugin-react": "^4.0.0",
    "eslint": "^8.50.0",
    "eslint-plugin-react-hooks": "^4.6.0",
    "prettier": "^3.0.0",
    "typescript": "^5.2.0",
    "vite": "^5.0.0",
    "vitest": "^1.0.0"
  }
}
```

### requirements.txt Template

```txt
# Django
Django==4.2.7
djangorestframework==3.14.0

# Database
psycopg2-binary==2.9.9

# API Documentation
drf-spectacular==0.26.5

# Authentication
djangorestframework-simplejwt==5.3.0

# CORS
django-cors-headers==4.3.0

# Environment
python-dotenv==1.0.0

# Security
django-ratelimit==4.1.0

# Testing
pytest==7.4.3
pytest-django==4.7.0
pytest-cov==4.1.0

# Code Quality
black==23.12.0
ruff==0.1.7
mypy==1.7.1

# Production
gunicorn==21.2.0
```

## Usage by wrk-zero-to-mvp-zoe

When starting a new project:

1. **agn-standards-builder-steve** creates directory structure
2. Copies configuration templates
3. Initializes package.json and requirements.txt
4. Creates .env.example
5. Sets up .gitignore
6. Creates README.md
7. Sets up linting/formatting configs
8. Creates initial CHANGELOG.md

Result: Project ready for development in minutes, with all best practices baked in.

## Customization

Templates can be customized for:
- Different tech stacks (Next.js, FastAPI, etc.)
- Different deployment platforms
- Company-specific requirements
- Industry standards (healthcare, finance, etc.)
