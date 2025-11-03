import { jest } from '@jest/globals';

process.env.PORT = '8081';
process.env.DATABASE_URL = 'postgres://postgres:postgres@localhost:5432/postgres';
process.env.REDIS_URL = 'redis://localhost:6379';
process.env.STORAGE_BASE_URL = 'http://localhost/storage/v1/object/public';
process.env.STORAGE_BUCKET_OUTFITS = 'outfits';
process.env.STORAGE_BUCKET_POSTS = 'posts';
process.env.RATE_LIMIT_PER_MIN = '60';
process.env.ALLOWED_CULTURES = 'korean,american';

const state = {
  profiles: new Map<string, any>(),
  posts: [] as any[],
  outfits: [] as any[],
  likes: new Set<string>(),
  saves: new Map<string, any>(),
  reports: [] as any[],
  generation_jobs: new Map<string, any>()
};

jest.mock('../src/db/pool.js', () => ({
  query: jest.fn(async (sql: string, params: any[] = []) => {
    if (sql.includes('INSERT INTO generation_jobs')) {
      const id = `job-${state.generation_jobs.size + 1}`;
      const job = { id, user_id: params[0], input: params[1], status: 'queued', created_at: new Date().toISOString(), result: null };
      state.generation_jobs.set(id, job);
      return { rows: [job] };
    }
    if (sql.startsWith('SELECT * FROM generation_jobs')) {
      const job = state.generation_jobs.get(params[0]);
      return { rows: job ? [job] : [] };
    }
    if (sql.startsWith('UPDATE generation_jobs')) {
      const job = state.generation_jobs.get(params[0]);
      if (!job) return { rows: [] };
      job.status = params[1] ?? job.status;
      job.result = params[2] ?? job.result;
      job.error = params[3] ?? job.error;
      job.updated_at = new Date().toISOString();
      return { rows: [job] };
    }
    if (sql.startsWith('INSERT INTO posts')) {
      const row = {
        id: `post-${state.posts.length + 1}`,
        user_id: params[0],
        caption: params[1],
        tags: params[2],
        culture: params[3],
        styles: params[4],
        image_url: params[5],
        like_count: 0,
        save_count: 0,
        created_at: new Date().toISOString()
      };
      state.posts.push(row);
      return { rows: [row] };
    }
    if (sql.includes('FROM profiles WHERE user_id')) {
      const profile = state.profiles.get(params[0]);
      return { rows: profile ? [profile] : [] };
    }
    if (sql.startsWith('INSERT INTO profiles')) {
      const row = {
        user_id: params[0],
        display_name: params[1],
        avatar_url: params[2],
        bio: params[3],
        height_cm: params[4],
        weight_kg: params[5],
        body_shape: params[6],
        skin_tone: params[7],
        fav_colors: params[8],
        base_styles: params[9],
        cultures: params[10],
        created_at: new Date().toISOString(),
        updated_at: new Date().toISOString()
      };
      state.profiles.set(params[0], row);
      return { rows: [row] };
    }
    if (sql.includes('INSERT INTO likes')) {
      state.likes.add(`${params[0]}:${params[1]}:${params[2]}`);
      return { rows: [] };
    }
    if (sql.includes('INSERT INTO saves')) {
      state.saves.set(`${params[0]}:${params[1]}:${params[2]}`, { collection: params[3] });
      return { rows: [] };
    }
    if (sql.includes('INSERT INTO reports')) {
      const row = {
        id: `report-${state.reports.length + 1}`,
        reporter_id: params[0],
        target_type: params[1],
        target_id: params[2],
        reason: params[3],
        created_at: new Date().toISOString()
      };
      state.reports.push(row);
      return { rows: [row] };
    }
    if (sql.includes('FROM posts')) {
      return { rows: state.posts };
    }
    if (sql.includes('FROM outfit_ideas')) {
      return { rows: state.outfits };
    }
    throw new Error(`Unhandled SQL in mock: ${sql}`);
  })
}));

jest.mock('../src/queues/generateOutfitQueue.js', () => ({
  generateOutfitQueue: { add: jest.fn().mockResolvedValue(undefined) }
}));

jest.mock('../src/middleware/auth.js', () => ({
  authMiddleware: (req: any, _res: any, next: any) => {
    req.user = { id: 'user-1', email: 'demo@example.com' };
    next();
  }
}));

jest.mock('../src/services/openai.js', () => ({
  chatCompletion: jest.fn().mockResolvedValue(
    JSON.stringify([
      {
        title: 'Test Outfit',
        culture: 'korean',
        styles: ['streetwear'],
        colors: ['black'],
        items: [{ type: 'jacket', fit: 'relaxed', color: 'black', brand: null }]
      }
    ])
  ),
  moderateText: jest.fn().mockResolvedValue({ flagged: false })
}));

jest.mock('../src/services/replicate.js', () => ({
  generateImage: jest.fn().mockResolvedValue({ url: 'https://example.com/outfit.jpg' })
}));

jest.mock('../src/db/migrate.js', () => ({
  runMigrations: jest.fn().mockResolvedValue(undefined)
}));

export { state };
