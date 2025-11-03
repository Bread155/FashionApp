import request from 'supertest';

import { createApp } from '../src/app.js';
import { state } from './setup.js';

const app = createApp();

describe('Posts API', () => {
  beforeEach(() => {
    state.posts.length = 0;
  });

  it('creates a post', async () => {
    const res = await request(app)
      .post('/v1/posts')
      .send({
        caption: 'City stroll',
        tags: ['urban'],
        culture: 'korean',
        styles: ['streetwear'],
        image_url: 'https://example.com/post.jpg'
      });

    expect(res.status).toBe(201);
    expect(res.body.caption).toBe('City stroll');
    expect(state.posts).toHaveLength(1);
  });
});
