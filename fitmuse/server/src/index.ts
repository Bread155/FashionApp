import { createServer } from 'node:http';

import { env } from './config/env.js';
import { runMigrations } from './db/migrate.js';
import { pool } from './db/pool.js';
import { logger } from './lib/logger.js';
import { createApp } from './app.js';
import './queues/workerBootstrap.js';

async function bootstrap() {
  await runMigrations();

  const app = createApp();
  const server = createServer(app);

  server.listen(env.port, () => {
    logger.info(`FitMuse API listening on port ${env.port}`);
  });
}

bootstrap().catch((err) => {
  logger.error('Failed to bootstrap application', { err });
  pool.end().catch(() => undefined);
  process.exit(1);
});
