/**
 * SunnySide Breakfast API — Cloudflare Worker
 *
 * Routes:
 *   GET /api/foods       -> all menu items
 *   GET /api/foods/:id   -> one menu item (404 if missing)
 *
 * Data lives in Cloudflare D1 (SQLite). See migrations/ for the schema and seed data.
 */

export interface Env {
  DB: D1Database;
  /** Comma-separated list of websites allowed to call this API from the browser. */
  ALLOWED_ORIGINS: string;
}

interface FoodRow {
  id: number;
  name: string;
  description: string | null;
  price: number;
  quantity: number;
  favorite: number;
  stars: number;
  imageUrl: string;
  cookTime: string | null;
  tags: string | null;
}

// Shape the frontend expects (see src/app/shared/models/Food.ts in the frontend repo).
function toFood(row: FoodRow) {
  return {
    ...row,
    favorite: row.favorite === 1,
    tags: row.tags ? row.tags.split(',').map((t) => t.trim()) : [],
  };
}

function corsHeaders(request: Request, env: Env): Record<string, string> {
  const origin = request.headers.get('Origin');
  const allowed = env.ALLOWED_ORIGINS.split(',').map((o) => o.trim());
  if (!origin || !allowed.includes(origin)) return {};
  return {
    'Access-Control-Allow-Origin': origin,
    'Access-Control-Allow-Methods': 'GET, OPTIONS',
    'Access-Control-Allow-Headers': 'Content-Type',
    'Access-Control-Max-Age': '86400',
    Vary: 'Origin',
  };
}

function json(data: unknown, status: number, extra: Record<string, string>): Response {
  return new Response(JSON.stringify(data), {
    status,
    headers: { 'Content-Type': 'application/json; charset=utf-8', ...extra },
  });
}

export default {
  async fetch(request: Request, env: Env): Promise<Response> {
    const url = new URL(request.url);
    const cors = corsHeaders(request, env);

    if (request.method === 'OPTIONS') {
      return new Response(null, { status: 204, headers: cors });
    }
    if (request.method !== 'GET') {
      return json({ error: 'Method not allowed' }, 405, { ...cors, Allow: 'GET, OPTIONS' });
    }

    try {
      if (url.pathname === '/api/foods' || url.pathname === '/api/foods/') {
        const { results } = await env.DB.prepare('SELECT * FROM foods ORDER BY id').all<FoodRow>();
        return json(results.map(toFood), 200, { ...cors, 'Cache-Control': 'public, max-age=60' });
      }

      const match = url.pathname.match(/^\/api\/foods\/(\d+)\/?$/);
      if (match) {
        const row = await env.DB.prepare('SELECT * FROM foods WHERE id = ?').bind(Number(match[1])).first<FoodRow>();
        if (!row) return json({ error: 'Food not found' }, 404, cors);
        return json(toFood(row), 200, { ...cors, 'Cache-Control': 'public, max-age=60' });
      }

      if (url.pathname === '/') {
        return json({ name: 'SunnySide Breakfast API', endpoints: ['/api/foods', '/api/foods/:id'] }, 200, cors);
      }

      return json({ error: 'Not found' }, 404, cors);
    } catch (err) {
      console.error('API error', err);
      return json({ error: 'Internal server error' }, 500, cors);
    }
  },
} satisfies ExportedHandler<Env>;
