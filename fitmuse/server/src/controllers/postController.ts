import type { Response } from 'express';

import { AuthenticatedRequest } from '../middleware/auth.js';
import { ensureTextSafe } from '../services/moderation.js';
import { query } from '../db/pool.js';
import type { PostCreateSchema } from '../services/validators.js';

export async function createPost(req: AuthenticatedRequest & PostCreateSchema, res: Response) {
  const { caption, tags, culture, styles, image_url } = req.body;
  await ensureTextSafe(caption);
  const { rows } = await query(
    `INSERT INTO posts (user_id, caption, tags, culture, styles, image_url)
     VALUES ($1, $2, $3, $4, $5, $6)
     RETURNING *`,
    [req.user!.id, caption, tags, culture ?? null, styles, image_url]
  );
  return res.status(201).json(rows[0]);
}
