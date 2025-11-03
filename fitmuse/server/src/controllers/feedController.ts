import type { Response } from 'express';

import { AuthenticatedRequest } from '../middleware/auth.js';
import { fetchFeed } from '../services/feed.js';
import type { FeedQuerySchema } from '../services/validators.js';

export async function getFeed(req: AuthenticatedRequest & FeedQuerySchema, res: Response) {
  const { tab, culture, limit, cursor } = req.query;
  const data = await fetchFeed({ tab, culture, limit, cursor });
  return res.json(data);
}
