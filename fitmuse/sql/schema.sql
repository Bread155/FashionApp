-- FitMuse database schema
create extension if not exists "uuid-ossp";
create extension if not exists pgcrypto;

create table if not exists profiles (
  user_id uuid primary key,
  display_name text,
  avatar_url text,
  bio text,
  height_cm int,
  weight_kg int,
  body_shape text check (body_shape in ('triangle','inverted','rectangle','oval','hourglass')),
  skin_tone text,
  fav_colors text[],
  base_styles text[],
  cultures text[],
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);

create table if not exists outfit_ideas (
  id uuid primary key default gen_random_uuid(),
  user_id uuid,
  title text,
  description text,
  culture text,
  styles text[],
  colors text[],
  items jsonb,
  image_url text,
  source text check (source in ('ai','user')),
  like_count int default 0,
  save_count int default 0,
  created_at timestamptz default now()
);

create table if not exists posts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  caption text,
  tags text[],
  culture text,
  styles text[],
  image_url text not null,
  like_count int default 0,
  save_count int default 0,
  created_at timestamptz default now()
);

create table if not exists likes (
  user_id uuid not null,
  target_type text check (target_type in ('post','outfit')),
  target_id uuid not null,
  created_at timestamptz default now(),
  primary key (user_id, target_type, target_id)
);

create table if not exists saves (
  user_id uuid not null,
  target_type text check (target_type in ('post','outfit')),
  target_id uuid not null,
  collection text default 'Default',
  created_at timestamptz default now(),
  primary key (user_id, target_type, target_id)
);

create table if not exists reports (
  id uuid primary key default gen_random_uuid(),
  reporter_id uuid,
  target_type text check (target_type in ('post','outfit')),
  target_id uuid not null,
  reason text,
  created_at timestamptz default now(),
  status text default 'open'
);

create table if not exists generation_jobs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null,
  input jsonb,
  status text check (status in ('queued','running','done','error')) default 'queued',
  result jsonb,
  created_at timestamptz default now(),
  updated_at timestamptz default now(),
  error text
);

create index if not exists idx_posts_created_at on posts (created_at desc);
create index if not exists idx_outfits_created_at on outfit_ideas (created_at desc);
create index if not exists idx_posts_tags on posts using gin (tags);
create index if not exists idx_outfits_styles on outfit_ideas using gin (styles);
