import { moderateText } from './openai.js';

export async function ensureTextSafe(text: string) {
  if (!text) return;
  const moderation = await moderateText(text);
  if (moderation.flagged) {
    throw Object.assign(new Error('Content failed moderation'), { code: 'moderation_failed', details: moderation });
  }
}
