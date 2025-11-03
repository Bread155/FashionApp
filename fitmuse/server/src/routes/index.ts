import { Router } from 'express';

import { authMiddleware } from '../middleware/auth.js';
import { validate } from '../middleware/validate.js';
import { suggestLimiter } from '../middleware/rateLimit.js';
import { createSuggestJob, getSuggestJob } from '../controllers/suggestController.js';
import { getFeed } from '../controllers/feedController.js';
import { createPost } from '../controllers/postController.js';
import { like, report, save } from '../controllers/interactionController.js';
import { getMe, updateMe } from '../controllers/profileController.js';
import {
  FeedQuerySchema,
  InteractionSchema,
  PostCreateSchema,
  ProfileUpdateSchema,
  ReportSchema,
  SuggestParamsSchema,
  SuggestRequestSchema
} from '../services/validators.js';

const router = Router();

router.get('/healthz', (_req, res) => res.json({ ok: true }));

router.use('/v1', authMiddleware);

router.post('/v1/suggest-outfits', suggestLimiter, validate(SuggestRequestSchema), createSuggestJob);
router.get('/v1/suggest-outfits/:id', validate(SuggestParamsSchema), getSuggestJob);

router.get('/v1/feed', validate(FeedQuerySchema), getFeed);
router.post('/v1/posts', validate(PostCreateSchema), createPost);
router.post('/v1/like', validate(InteractionSchema), like);
router.post('/v1/save', validate(InteractionSchema), save);
router.post('/v1/report', validate(ReportSchema), report);
router.get('/v1/me', getMe);
router.put('/v1/me', validate(ProfileUpdateSchema), updateMe);

export default router;
