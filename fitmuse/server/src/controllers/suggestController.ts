import type { Response } from 'express';

import { AuthenticatedRequest } from '../middleware/auth.js';
import { createGenerationJob, getGenerationJob } from '../services/generation.js';
import { ensureTextSafe } from '../services/moderation.js';
import type { SuggestRequestSchema, SuggestParamsSchema } from '../services/validators.js';
import { generateOutfitQueue } from '../queues/generateOutfitQueue.js';

export async function createSuggestJob(req: AuthenticatedRequest & SuggestRequestSchema, res: Response) {
  const { profile, context } = req.body;
  await ensureTextSafe(context.occasion);
  const job = await createGenerationJob(req.user!.id, { profile, context });
  await generateOutfitQueue.add('generate', { jobId: job.id }, { removeOnComplete: true, removeOnFail: true });
  return res.status(202).json({ id: job.id, status: job.status, created_at: job.created_at });
}

export async function getSuggestJob(req: AuthenticatedRequest & SuggestParamsSchema, res: Response) {
  const job = await getGenerationJob(req.params.id);
  if (!job) {
    return res.status(404).json({ code: 'not_found', message: 'Generation job not found' });
  }
  if (job.user_id !== req.user!.id) {
    return res.status(403).json({ code: 'forbidden', message: 'Access denied' });
  }
  return res.json({ id: job.id, status: job.status, result: job.result, error: job.error });
}
