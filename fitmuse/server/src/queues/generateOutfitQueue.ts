import { Queue } from 'bullmq';

import { env } from '../config/env.js';
import { logger } from '../lib/logger.js';

export const generateOutfitQueue = new Queue('generate-outfit', {
  connection: env.redisUrl,
  defaultJobOptions: {
    attempts: 2,
    backoff: { type: 'exponential', delay: 5000 }
  }
});

generateOutfitQueue.on('error', (err) => logger.error('Queue error', { err }));
