import type { Request, Response, NextFunction } from 'express';

import { logger } from '../lib/logger.js';

export function errorHandler(err: unknown, _req: Request, res: Response, _next: NextFunction) {
  logger.error('Unhandled error', { err });
  return res.status(500).json({ code: 'internal_error', message: 'An unexpected error occurred' });
}
