import fs from 'node:fs';
import path from 'node:path';

import { logger } from '../lib/logger.js';
import { pool } from './pool.js';

export async function runMigrations() {
  const schemaPath = path.resolve(process.cwd(), '../sql/schema.sql');
  const sql = fs.readFileSync(schemaPath, 'utf-8');
  logger.info('Running database migrations');
  await pool.query(sql);
  logger.info('Database migrations complete');
}
