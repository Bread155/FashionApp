import request from 'supertest';

import { createApp } from '../src/app.js';
import { state } from './setup.js';
import { generateOutfitQueue } from '../src/queues/generateOutfitQueue.js';

const app = createApp();

describe('Suggest outfits API', () => {
  beforeEach(() => {
    state.generation_jobs.clear();
    (generateOutfitQueue.add as jest.Mock).mockClear();
  });

  it('creates a generation job', async () => {
    const res = await request(app)
      .post('/v1/suggest-outfits')
      .send({
        profile: {
          height_cm: 170,
          weight_kg: 65,
          body_shape: 'rectangle',
          fav_colors: ['black'],
          base_styles: ['streetwear'],
          cultures: ['korean']
        },
        context: {
          occasion: 'Dinner in Seoul',
          weather: { temp_c: 20, condition: 'clear' },
          num: 4
        }
      });

    expect(res.status).toBe(202);
    expect(res.body.id).toBeDefined();
    expect(generateOutfitQueue.add).toHaveBeenCalled();
  });

  it('validates request body', async () => {
    const res = await request(app).post('/v1/suggest-outfits').send({});
    expect(res.status).toBe(400);
  });
});
