import { z } from 'zod';

import { query } from '../db/pool.js';
import { logger } from '../lib/logger.js';
import type { ProfileSchema, SuggestContextSchema } from './validators.js';

const OutfitItemSchema = z.object({
  type: z.string(),
  fit: z.string(),
  color: z.string(),
  brand: z.string().nullable().optional(),
  link: z.string().url().nullable().optional()
});

export const OutfitPlanSchema = z.object({
  title: z.string(),
  culture: z.string(),
  styles: z.array(z.string()),
  colors: z.array(z.string()),
  items: z.array(OutfitItemSchema),
  tips: z.string().optional()
});

export async function createGenerationJob(userId: string, input: { profile: z.infer<typeof ProfileSchema>; context: z.infer<typeof SuggestContextSchema> }) {
  const { rows } = await query(
    'INSERT INTO generation_jobs (user_id, input) VALUES ($1, $2) RETURNING id, status, created_at',
    [userId, input],
  );
  return rows[0];
}

export async function getGenerationJob(id: string) {
  const { rows } = await query('SELECT * FROM generation_jobs WHERE id = $1', [id]);
  return rows[0];
}

export async function updateGenerationJob(id: string, data: { status?: string; result?: unknown; error?: string }) {
  const { rows } = await query(
    'UPDATE generation_jobs SET status = COALESCE($2, status), result = COALESCE($3, result), error = COALESCE($4, error), updated_at = now() WHERE id = $1 RETURNING *',
    [id, data.status ?? null, data.result ?? null, data.error ?? null],
  );
  return rows[0];
}

export async function persistOutfitIdeas(userId: string, outfits: z.infer<typeof OutfitPlanSchema>[], imageUrls: string[]) {
  const inserted: unknown[] = [];
  for (let i = 0; i < outfits.length; i += 1) {
    const outfit = outfits[i];
    const imageUrl = imageUrls[i];
    const { rows } = await query(
      `INSERT INTO outfit_ideas (user_id, title, description, culture, styles, colors, items, image_url, source)
       VALUES ($1, $2, $3, $4, $5, $6, $7, $8, 'ai') RETURNING *`,
      [userId, outfit.title, outfit.tips ?? null, outfit.culture, outfit.styles, outfit.colors, outfit.items, imageUrl],
    );
    inserted.push(rows[0]);
  }
  logger.info('Persisted outfit ideas', { count: inserted.length });
  return inserted;
}
