import { Pool } from 'pg';

import { env } from '../config/env.js';
import { logger } from '../lib/logger.js';

export const pool = new Pool({ connectionString: env.databaseUrl });

pool.on('error', (err) => {
  logger.error('Unexpected database error', { err });
});

export const query = (text: string, params?: unknown[]) => pool.query(text, params);
