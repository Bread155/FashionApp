-- Demo user profile and content
insert into profiles (user_id, display_name, avatar_url, bio, height_cm, weight_kg, body_shape, skin_tone, fav_colors, base_styles, cultures)
values ('11111111-1111-1111-1111-111111111111', 'Demo Muse', 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab',
        'Exploring global streetwear one look at a time.', 168, 60, 'rectangle', 'warm',
        array['olive','cream','black'], array['streetwear','minimal'], array['korean','american'])
on conflict (user_id) do nothing;

insert into posts (id, user_id, caption, tags, culture, styles, image_url, like_count, save_count)
values
  ('22222222-2222-2222-2222-222222222221', '11111111-1111-1111-1111-111111111111', 'Layered neutrals for crisp mornings', array['layering','neutrals'], 'korean', array['streetwear'], 'https://images.unsplash.com/photo-1524504388940-b1c1722653e1', 12, 5),
  ('22222222-2222-2222-2222-222222222222', '11111111-1111-1111-1111-111111111111', 'Weekend denim and pops of yellow', array['denim','casual'], 'american', array['casual'], 'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f', 8, 3),
  ('22222222-2222-2222-2222-222222222223', '11111111-1111-1111-1111-111111111111', 'Monochrome city walk', array['monochrome'], 'japanese', array['minimal'], 'https://images.unsplash.com/photo-1503341455253-b2e723bb3dbb', 20, 9)
on conflict (id) do nothing;

insert into outfit_ideas (id, user_id, title, description, culture, styles, colors, items, image_url, source, like_count, save_count)
values
  ('33333333-3333-3333-3333-333333333331', null, 'Seoul Sunrise Layers', 'Light trench with tonal layers.', 'korean', array['streetwear','layered'], array['beige','cream','black'], '[{"type":"trench coat","fit":"relaxed","color":"beige"},{"type":"sweater","fit":"slim","color":"cream"},{"type":"trousers","fit":"tapered","color":"black"}]'::jsonb,
   'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab', 'ai', 15, 7),
  ('33333333-3333-3333-3333-333333333332', null, 'Harajuku Contrast Play', 'Bold contrast with tailored edges.', 'japanese', array['streetwear','avant-garde'], array['black','white','red'], '[{"type":"blazer","fit":"oversized","color":"black"},{"type":"shirt","fit":"boxy","color":"white"},{"type":"pants","fit":"wide","color":"red"}]'::jsonb,
   'https://images.unsplash.com/photo-1487412720507-e7ab37603c6f', 'ai', 10, 4),
  ('33333333-3333-3333-3333-333333333333', null, 'Parisian Effortless Chic', 'Soft textures for a stroll.', 'french', array['chic','minimal'], array['navy','cream'], '[{"type":"coat","fit":"tailored","color":"navy"},{"type":"knit","fit":"relaxed","color":"cream"},{"type":"jeans","fit":"straight","color":"blue"}]'::jsonb,
   'https://images.unsplash.com/photo-1503341455253-b2e723bb3dbb', 'ai', 18, 11)
on conflict (id) do nothing;
