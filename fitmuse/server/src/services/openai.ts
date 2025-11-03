import axios from 'axios';

import { env } from '../config/env.js';
import { logger } from '../lib/logger.js';

type ChatMessage = { role: 'system' | 'user'; content: string };

type OpenAIResponse = {
  choices: { message: { content: string } }[];
};

const OPENAI_BASE = 'https://api.openai.com/v1';

export async function chatCompletion(messages: ChatMessage[], responseFormat?: { type: string }) {
  if (!env.openAiKey) {
    logger.warn('OPENAI_API_KEY missing, returning mock planner response');
    return JSON.stringify([
      {
        title: 'Mock Look',
        culture: 'korean',
        styles: ['streetwear'],
        colors: ['black', 'white'],
        items: [
          { type: 'jacket', fit: 'relaxed', color: 'black', brand: null },
          { type: 'pants', fit: 'slim', color: 'white', brand: null }
        ],
        tips: 'Add a pop of color with accessories.'
      }
    ]);
  }

  const { data } = await axios.post<OpenAIResponse>(
    `${OPENAI_BASE}/chat/completions`,
    {
      model: 'gpt-4o-mini',
      messages,
      response_format: responseFormat
    },
    {
      headers: {
        Authorization: `Bearer ${env.openAiKey}`,
        'Content-Type': 'application/json'
      }
    }
  );

  return data.choices[0].message.content;
}

export async function moderateText(text: string) {
  if (!env.openAiKey) {
    return { flagged: false };
  }

  const { data } = await axios.post(
    `${OPENAI_BASE}/moderations`,
    { model: 'omni-moderation-latest', input: text },
    { headers: { Authorization: `Bearer ${env.openAiKey}`, 'Content-Type': 'application/json' } }
  );

  const result = data.results?.[0];
  return { flagged: Boolean(result?.flagged), categories: result?.categories };
}
