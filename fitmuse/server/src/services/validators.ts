import { z } from 'zod';

export const ProfileSchema = z.object({
  height_cm: z.number().int().min(120).max(230),
  weight_kg: z.number().min(30).max(200),
  body_shape: z.enum(['triangle', 'inverted', 'rectangle', 'oval', 'hourglass']),
  fav_colors: z.array(z.string()).max(8).default([]),
  base_styles: z.array(z.string()).max(8).default([]),
  cultures: z.array(z.string()).min(1).max(5)
});

export const SuggestContextSchema = z.object({
  occasion: z.string().min(2),
  weather: z.object({ temp_c: z.number(), condition: z.string() }).optional(),
  budget: z.enum(['low', 'mid', 'high']).optional(),
  num: z.number().int().min(4).max(10).default(8)
});

export const SuggestRequestSchema = z.object({
  body: z.object({
    profile: ProfileSchema,
    context: SuggestContextSchema
  })
});

export const SuggestParamsSchema = z.object({
  params: z.object({ id: z.string().uuid() })
});

export const FeedQuerySchema = z.object({
  query: z.object({
    tab: z.enum(['for_you', 'cultures']).default('for_you'),
    culture: z.string().optional(),
    limit: z.coerce.number().int().min(1).max(50).default(20),
    cursor: z.string().optional()
  })
});

export const PostCreateSchema = z.object({
  body: z.object({
    caption: z.string().min(1).max(500),
    tags: z.array(z.string()).max(8).default([]),
    culture: z.string().optional(),
    styles: z.array(z.string()).max(8).default([]),
    image_url: z.string().url()
  })
});

export const InteractionSchema = z.object({
  body: z.object({
    target_type: z.enum(['post', 'outfit']),
    target_id: z.string().uuid(),
    collection: z.string().optional()
  })
});

export const ReportSchema = z.object({
  body: z.object({
    target_type: z.enum(['post', 'outfit']),
    target_id: z.string().uuid(),
    reason: z.string().min(3)
  })
});

export const ProfileUpdateSchema = z.object({
  body: ProfileSchema.extend({
    display_name: z.string().min(2).max(80).optional(),
    avatar_url: z.string().url().optional(),
    bio: z.string().max(280).optional(),
    skin_tone: z.string().optional()
  })
});
