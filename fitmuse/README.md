# FitMuse

FitMuse is an AI-powered outfit stylist and community app. The monorepo includes a Flutter mobile client and a TypeScript Express backend that integrates with OpenAI, Replicate SDXL, and Supabase-compatible Postgres + storage.

## Repository structure

```
fitmuse/
  mobile/                 # Flutter app (Riverpod + GoRouter)
  server/                 # Node + Express + TypeScript backend
  sql/                    # Database schema and seeds
  ops/                    # Dockerfiles, docker-compose, deployment notes
  docs/                   # Architecture, API docs, AI prompts
  .github/workflows/      # Continuous integration pipelines
```

## Requirements

- Node.js 20+
- npm 9+
- Flutter 3.22+
- Docker 24+
- Docker Compose v2

Create a `.env` from the provided template:

```bash
cp .env.example server/.env
```

Populate the file with your Supabase, OpenAI, and Replicate credentials.

## Quickstart

### 1. Run infrastructure

```bash
docker compose -f ops/docker-compose.yml up -d
```

This command starts Postgres, Redis, and the API server. The server applies migrations on startup.

### 2. Seed data

```bash
docker exec -it fitmuse-db psql -U postgres -f /app/sql/seed.sql
```

### 3. Backend development

```bash
cd server
npm install
npm run dev
```

The server exposes `http://localhost:8080`.

### 4. Mobile development

```bash
cd mobile
flutter pub get
flutter run
```

Log in with the demo Supabase user from the seed data or create a new account in Supabase auth.

## Testing

```bash
cd server
npm test
```

```bash
cd mobile
flutter analyze
```

## Docker images

Build the backend image:

```bash
docker build -t fitmuse-server -f ops/server.Dockerfile .
```

## CI

GitHub Actions workflow (`.github/workflows/ci.yml`) runs linting, type checking, tests, and Docker builds on every push and pull request.

## Documentation

- `docs/architecture.md`: system overview and data flow
- `docs/api.md`: REST endpoints with curl examples
- `docs/prompts.md`: AI prompt templates and moderation notes
- `docs/api.yaml`: OpenAPI specification

## Known limitations

- AI integrations use stubbed responses in development/testing; configure keys for live output.
- Storage integration assumes a Supabase project; update URLs for other S3-compatible providers.
- Mobile analytics is stubbed and requires Firebase project configuration.

## Screenshots

Placeholder screenshots are listed in `docs/architecture.md`; update once real assets are captured.

