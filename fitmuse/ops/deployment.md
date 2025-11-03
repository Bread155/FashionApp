# Deployment Notes

1. Build and push the API image:
   ```bash
   docker build -t ghcr.io/<org>/fitmuse-server -f ops/server.Dockerfile .
   docker push ghcr.io/<org>/fitmuse-server
   ```
2. Provision managed Postgres + Redis. Apply `sql/schema.sql` then `sql/seed.sql`.
3. Configure environment variables matching `.env.example`.
4. Run the container with `docker run --env-file .env ghcr.io/<org>/fitmuse-server`.
5. Point Supabase Storage public bucket URLs to `STORAGE_BASE_URL`.
6. Ensure worker replicas run the same container to process BullMQ jobs.

