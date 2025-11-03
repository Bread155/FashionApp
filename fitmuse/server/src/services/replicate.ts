import axios from 'axios';

import { env } from '../config/env.js';
import { logger } from '../lib/logger.js';

export interface GeneratedImage {
  url: string;
}

export async function generateImage(prompt: string): Promise<GeneratedImage> {
  if (!env.replicateToken) {
    logger.warn('REPLICATE_API_TOKEN missing, returning placeholder image');
    return { url: 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab' };
  }

  const response = await axios.post(
    'https://api.replicate.com/v1/predictions',
    {
      version: 'e836bde3e7d4a4a9387c19a0a9b0ce3f2e345d20df4e9c6dbd6f7b17b9df7c13',
      input: { prompt }
    },
    {
      headers: {
        Authorization: `Token ${env.replicateToken}`,
        'Content-Type': 'application/json'
      }
    }
  );

  const output = response.data.output?.[0];
  if (!output) {
    throw new Error('Replicate returned no output');
  }

  return { url: output };
}
