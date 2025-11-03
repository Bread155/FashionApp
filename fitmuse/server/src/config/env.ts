import dotenv from 'dotenv';

dotenv.config();

const requiredEnv = [
  'PORT',
  'DATABASE_URL',
  'REDIS_URL',
  'STORAGE_BASE_URL',
  'STORAGE_BUCKET_OUTFITS',
  'STORAGE_BUCKET_POSTS',
  'RATE_LIMIT_PER_MIN',
  'ALLOWED_CULTURES'
] as const;

type RequiredEnv = (typeof requiredEnv)[number];

const missing: RequiredEnv[] = requiredEnv.filter((key) => !process.env[key]);

if (missing.length > 0) {
  throw new Error(`Missing required environment variables: ${missing.join(', ')}`);
}

export const env = {
  port: Number(process.env.PORT || 8080),
  databaseUrl: process.env.DATABASE_URL!,
  redisUrl: process.env.REDIS_URL!,
  storageBaseUrl: process.env.STORAGE_BASE_URL!,
  storageBucketOutfits: process.env.STORAGE_BUCKET_OUTFITS!,
  storageBucketPosts: process.env.STORAGE_BUCKET_POSTS!,
  jwtJwksUrl: process.env.JWT_JWKS_URL,
  supabaseJwtSecret: process.env.SUPABASE_JWT_SECRET,
  openAiKey: process.env.OPENAI_API_KEY,
  replicateToken: process.env.REPLICATE_API_TOKEN,
  rateLimitPerMin: Number(process.env.RATE_LIMIT_PER_MIN || 60),
  allowedCultures: process.env.ALLOWED_CULTURES!.split(',').map((c) => c.trim().toLowerCase())
};
