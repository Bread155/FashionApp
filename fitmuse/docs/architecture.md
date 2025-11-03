# FitMuse Architecture

```
+-------------+        HTTPS         +-------------+        Queue        +-----------+
|  Flutter    |  ----------------->  |  Express    |  --------------->  | BullMQ /  |
|  Mobile App |                     |  API Server |                   | Redis     |
+-------------+                     +-------------+                   +-----------+
       |                                     |                               |
       | GraphQL-like JSON API               | Postgres (SQL)                |  Worker pulls jobs
       v                                     v                               v
+-------------+                       +--------------+               +-------------------+
| Supabase    |<--------------------->| Postgres DB  |<------------->| AI Worker (OpenAI |
| Auth/Storage|   Signed URLs & JWT   +--------------+   Read/write  |  + Replicate)     |
+-------------+                                                       +-------------------+
                                                                    |
                                                                    v
                                                              +-------------+
                                                              | CDN Images  |
                                                              +-------------+
```

## Request Flow

1. **Mobile client** authenticates with Supabase (email OTP). It stores the JWT for API calls.
2. When users request outfit ideas, the client calls `POST /v1/suggest-outfits` with profile + context.
3. **API server** validates input (Zod), runs OpenAI moderation, persists a generation job, and enqueues BullMQ work.
4. **Worker** consumes jobs, asks OpenAI for a styling plan, then calls Replicate SDXL to generate imagery. URLs are normalized to Supabase storage buckets and persisted as `outfit_ideas`.
5. Clients poll `GET /v1/suggest-outfits/:id` until the job returns `status=done` with outfit cards.
6. Feed requests mix AI outfits and community posts ordered by engagement.

## Data

- Postgres schema lives in `sql/schema.sql`; the server executes migrations on boot.
- Seed data provides a demo profile, posts, and outfits.
- Storage buckets (`avatars/`, `posts/`, `outfits/`) serve CDN-ready URLs.

## Operational Notes

- Docker Compose provisions Postgres + Redis; the server container waits for migrations.
- Logs use Winston and flow to STDOUT for centralized aggregation.
- GitHub Actions run linting, tests, and Docker build.

## Analytics & Monitoring

- Mobile app integrates a Firebase analytics wrapper (stubbed). Events for onboarding, generation success/failure, likes, and post creation are emitted.
- Server logs include job lifecycle events for easy tracing.

## Screenshots

Update this section with real screenshots when available.

