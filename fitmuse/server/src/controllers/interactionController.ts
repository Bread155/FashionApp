import type { Response } from 'express';

import { AuthenticatedRequest } from '../middleware/auth.js';
import { query } from '../db/pool.js';
import type { InteractionSchema, ReportSchema } from '../services/validators.js';
import { ensureTextSafe } from '../services/moderation.js';

export async function like(req: AuthenticatedRequest & InteractionSchema, res: Response) {
  const { target_type, target_id } = req.body;
  await query(
    `INSERT INTO likes (user_id, target_type, target_id)
     VALUES ($1, $2, $3)
     ON CONFLICT DO NOTHING`,
    [req.user!.id, target_type, target_id]
  );
  return res.status(204).send();
}

export async function save(req: AuthenticatedRequest & InteractionSchema, res: Response) {
  const { target_type, target_id, collection } = req.body;
  await query(
    `INSERT INTO saves (user_id, target_type, target_id, collection)
     VALUES ($1, $2, $3, $4)
     ON CONFLICT (user_id, target_type, target_id)
     DO UPDATE SET collection = EXCLUDED.collection`,
    [req.user!.id, target_type, target_id, collection ?? 'Default']
  );
  return res.status(204).send();
}

export async function report(req: AuthenticatedRequest & ReportSchema, res: Response) {
  const { target_type, target_id, reason } = req.body;
  await ensureTextSafe(reason);
  const { rows } = await query(
    `INSERT INTO reports (reporter_id, target_type, target_id, reason)
     VALUES ($1, $2, $3, $4)
     RETURNING *`,
    [req.user!.id, target_type, target_id, reason]
  );
  return res.status(201).json(rows[0]);
}
