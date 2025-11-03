import rateLimit from 'express-rate-limit';

import { env } from '../config/env.js';

export const suggestLimiter = rateLimit({
  windowMs: 60 * 1000,
  max: env.rateLimitPerMin,
  standardHeaders: true,
  legacyHeaders: false,
  message: { code: 'rate_limited', message: 'Too many outfit suggestions requested. Please try again later.' }
});
