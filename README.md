# Gifts Store — API

Rails 7 API-only app with GraphQL (`POST /api/graphql`). JWT auth; PostgreSQL in production via `DATABASE_URL`.

## Requirements

- Ruby 3.2.x (see `.ruby-version`)
- PostgreSQL in production

## Setup (local)

```bash
bundle install
bin/rails db:prepare
bin/rails server
```

GraphQL: `POST http://localhost:3000/api/graphql`

## Production (Render, etc.)

- **Build:** `bundle install`
- **Start:** `bundle exec puma -C config/puma.rb` (see `Procfile`)
- **Env:** `DATABASE_URL`, `SECRET_KEY_BASE`, `RAILS_ENV=production`, `CORS_ORIGINS` (your frontend `https://...` origin)
- **Pre-deploy:** `bundle exec rails db:migrate`

Copy `.env.example` for variable names; set secrets only on the host.
