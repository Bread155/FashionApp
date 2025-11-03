import type { Response } from 'express';

import { AuthenticatedRequest } from '../middleware/auth.js';
import { query } from '../db/pool.js';
import type { ProfileUpdateSchema } from '../services/validators.js';

export async function getMe(req: AuthenticatedRequest, res: Response) {
  const { rows } = await query('SELECT * FROM profiles WHERE user_id = $1', [req.user!.id]);
  if (!rows[0]) {
    return res.status(404).json({ code: 'not_found', message: 'Profile not found' });
  }
  return res.json(rows[0]);
}

export async function updateMe(req: AuthenticatedRequest & ProfileUpdateSchema, res: Response) {
  const fields = req.body;
  const { rows } = await query(
    `INSERT INTO profiles (user_id, display_name, avatar_url, bio, height_cm, weight_kg, body_shape, skin_tone, fav_colors, base_styles, cultures)
     VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10, $11)
     ON CONFLICT (user_id)
     DO UPDATE SET display_name = EXCLUDED.display_name,
                   avatar_url = EXCLUDED.avatar_url,
                   bio = EXCLUDED.bio,
                   height_cm = EXCLUDED.height_cm,
                   weight_kg = EXCLUDED.weight_kg,
                   body_shape = EXCLUDED.body_shape,
                   skin_tone = EXCLUDED.skin_tone,
                   fav_colors = EXCLUDED.fav_colors,
                   base_styles = EXCLUDED.base_styles,
                   cultures = EXCLUDED.cultures,
                   updated_at = now()
     RETURNING *`,
    [
      req.user!.id,
      fields.display_name ?? null,
      fields.avatar_url ?? null,
      fields.bio ?? null,
      fields.height_cm,
      fields.weight_kg,
      fields.body_shape,
      fields.skin_tone ?? null,
      fields.fav_colors,
      fields.base_styles,
      fields.cultures
    ]
  );
  return res.json(rows[0]);
}
