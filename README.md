# SunnySide Breakfast — API (backend)

The backend for [SunnySide Breakfast](https://sunnysidebreakfast.isaacstanek.com). It's a small
[Cloudflare Worker](https://developers.cloudflare.com/workers/) written in TypeScript that serves the
menu from a [Cloudflare D1](https://developers.cloudflare.com/d1/) (SQLite) database.

- **Live API:** https://sunnyside-breakfast.isaacstanek.com/api/foods
- **Frontend repo:** [sunnysidebreakfast_app-frontend](https://github.com/CurryFan828/sunnysidebreakfast_app-frontend)

> This repo used to hold a PHP + MySQL backend. It was replaced by this Worker in the Cloudflare migration.

## Endpoints

| Method | Path | Returns |
|---|---|---|
| GET | `/api/foods` | All menu items (JSON array) |
| GET | `/api/foods/:id` | One menu item, or 404 |

Example item:

```json
{ "id": 1, "name": "Orange Juice", "price": 4, "favorite": false, "stars": 4.5,
  "imageUrl": "/assets/foods/drink-1.jpg", "cookTime": "0-5",
  "tags": ["Drinks", "Orange", "Breakfast", "Juice"], "description": "...", "quantity": 0 }
```

`imageUrl` paths are served by the frontend site, not by this API.

**CORS:** browsers may call the API only from the origins listed in `ALLOWED_ORIGINS` in
`wrangler.jsonc`: the live frontend plus `localhost:4200` and `localhost:8788` for local development.

## Project structure

```
src/index.ts                     # The Worker: routing, CORS, D1 queries
migrations/0001_create_foods.sql # Table schema + menu seed data
wrangler.jsonc                   # Worker name, custom domain, D1 binding, vars
.github/workflows/deploy.yml     # Auto-deploy on push to main
```

## Run locally

Requires Node.js 20+.

```bash
npm install
npm run db:migrate:local   # creates a local SQLite copy of the DB in .wrangler/
npm run dev                # http://localhost:8787/api/foods
```

To test with the frontend, run the frontend at the same time (`npm run dev` there → http://localhost:8788).
When it runs on `localhost`, the frontend calls this API at `localhost:8787` automatically.

## Changing the menu / database

Don't edit an existing migration. Add a new file instead, e.g. `migrations/0002_add_bagels.sql`:

```bash
npx wrangler d1 migrations create sunnyside-breakfast-db add_bagels
```

Test it with `npm run db:migrate:local`. Then apply it to the live database yourself; auto-deploy doesn't do this step:

```bash
npx wrangler login          # if not already logged in
npm run db:migrate:remote
```

## Deploying

Every push to `main` triggers GitHub Actions (`.github/workflows/deploy.yml`), which:

1. installs dependencies and typechecks
2. deploys the Worker

Database migrations are **not** applied automatically (see "Changing the menu / database" above).

The workflow uses the repo secrets `CLOUDFLARE_API_TOKEN` and `CLOUDFLARE_ACCOUNT_ID`.
Manual deploy: `npm run db:migrate:remote && npm run deploy`.
