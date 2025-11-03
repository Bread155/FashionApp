import request from 'supertest';

import { createApp } from '../src/app.js';
import { state } from './setup.js';

const app = createApp();

describe('Feed API', () => {
  beforeEach(() => {
    state.posts.length = 0;
    state.outfits.length = 0;
  });

  it('returns mixed feed items', async () => {
    state.posts.push({
      id: 'post-1',
      user_id: 'user-1',
      caption: 'Hello',
      tags: ['tag'],
      culture: 'korean',
      styles: ['streetwear'],
      image_url: 'https://example.com/post.jpg',
      like_count: 0,
      save_count: 0,
      created_at: new Date().toISOString()
    });
    state.outfits.push({
      id: 'outfit-1',
      user_id: 'user-1',
      title: 'Look',
      description: 'desc',
      culture: 'korean',
      styles: ['streetwear'],
      colors: ['black'],
      items: [],
      image_url: 'https://example.com/outfit.jpg',
      source: 'ai',
      like_count: 0,
      save_count: 0,
      created_at: new Date().toISOString()
    });

    const res = await request(app).get('/v1/feed');
    expect(res.status).toBe(200);
    expect(res.body.items).toHaveLength(2);
  });
});
