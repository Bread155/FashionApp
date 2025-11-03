import { query } from '../db/pool.js';

export interface FeedItem {
  id: string;
  type: 'post' | 'outfit';
  title: string | null;
  caption: string | null;
  culture: string | null;
  styles: string[] | null;
  image_url: string;
  like_count: number;
  save_count: number;
  created_at: string;
  description?: string | null;
  items?: unknown;
  source?: string | null;
}

export async function fetchFeed({ tab, culture, limit, cursor }: { tab: string; culture?: string; limit: number; cursor?: string }) {
  const cursorTimestamp = cursor ? new Date(Number(cursor)) : null;
  const params: unknown[] = [];
  let whereClause = '';

  if (culture) {
    params.push(culture.toLowerCase());
    whereClause = 'WHERE lower(culture) = $' + params.length;
  }

  if (cursorTimestamp) {
    params.push(cursorTimestamp.toISOString());
    whereClause += (whereClause ? ' AND ' : 'WHERE ') + 'created_at < $' + params.length;
  }

  const limitParam = limit + 1;
  params.push(limitParam);

  const sql = `
    (
      SELECT id, 'post'::text AS type, NULL AS title, caption, culture, styles, image_url, like_count, save_count, created_at, NULL AS description, NULL AS items, NULL AS source
      FROM posts
      ${whereClause}
    )
    UNION ALL
    (
      SELECT id, 'outfit'::text AS type, title, NULL AS caption, culture, styles, image_url, like_count, save_count, created_at, description, items, source
      FROM outfit_ideas
      ${whereClause}
    )
    ORDER BY created_at DESC
    LIMIT $${params.length}
  `;

  const { rows } = await query(sql, params);

  const hasNext = rows.length > limit;
  const sliced = rows.slice(0, limit) as FeedItem[];
  const nextCursor = hasNext ? String(new Date(sliced[sliced.length - 1].created_at).getTime()) : null;

  return { items: sliced, nextCursor };
}
