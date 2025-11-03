import { Worker } from 'bullmq';
import { z } from 'zod';

import { env } from '../config/env.js';
import { logger } from '../lib/logger.js';
import { chatCompletion } from '../services/openai.js';
import { generateImage } from '../services/replicate.js';
import { buildPublicUrl } from '../services/storage.js';
import { OutfitPlanSchema, persistOutfitIdeas, updateGenerationJob, getGenerationJob } from '../services/generation.js';

const JobPayloadSchema = z.object({ jobId: z.string().uuid() });

export const worker = new Worker(
  'generate-outfit',
  async (job) => {
    const payload = JobPayloadSchema.parse(job.data);
    const generationJob = await getGenerationJob(payload.jobId);
    if (!generationJob) {
      throw new Error('Job not found');
    }

    await updateGenerationJob(payload.jobId, { status: 'running' });

    const profile = generationJob.input.profile;
    const context = generationJob.input.context;

    const prompt = `You are an expert fashion stylist. Generate N=${context.num} culturally-aware outfit plans as a compact JSON array.
User: ${profile.height_cm}cm, ${profile.weight_kg}kg, body shape ${profile.body_shape}.
Preferences: colors=${profile.fav_colors}, styles=${profile.base_styles}, cultures=${profile.cultures}.
Context: ${context.occasion}, weather ${context.weather?.temp_c ?? 'n/a'}C ${context.weather?.condition ?? 'clear'}, budget=${context.budget ?? 'mid'}.
Each plan: {"title":"...","culture":"<one of user's cultures>","styles":[...],"colors":[...],"items":[{"type":"...","fit":"...","color":"...","brand":null}],"tips":"1 short styling tip"}
Output ONLY a minified JSON array.`;

    const rawPlans = await chatCompletion(
      [
        { role: 'system', content: 'You are FitMuse, a fashion-forward AI stylist.' },
        { role: 'user', content: prompt }
      ],
      { type: 'json_object' }
    );

    const parsed = JSON.parse(rawPlans);
    const outfitPlans = z.array(OutfitPlanSchema).parse(parsed);

    const imageUrls: string[] = [];
    for (const plan of outfitPlans) {
      const itemsText = plan.items.map((item) => `${item.fit} ${item.color} ${item.type}`).join(', ');
      const imagePrompt = `Photorealistic editorial full-body fashion photo. Aesthetic: ${plan.culture} ${plan.styles.join(' ')} streetwear. Outfit items: ${itemsText}. Neutral background, natural lighting, 50mm perspective.`;
      const generated = await generateImage(imagePrompt);
      imageUrls.push(generated.url.startsWith('http') ? generated.url : buildPublicUrl(env.storageBucketOutfits, generated.url));
    }

    const outfits = await persistOutfitIdeas(generationJob.user_id, outfitPlans, imageUrls);
    await updateGenerationJob(payload.jobId, { status: 'done', result: { outfits } });
  },
  { connection: env.redisUrl }
);

worker.on('completed', (job) => logger.info('Generation job completed', { id: job.id }));
worker.on('failed', async (job, err) => {
  logger.error('Generation job failed', { jobId: job?.id, err });
  if (job?.data?.jobId) {
    await updateGenerationJob(job.data.jobId, { status: 'error', error: err?.message ?? 'Unknown error' });
  }
});
