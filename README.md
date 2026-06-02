# Instagram Feed Clone

A view-only Instagram-style feed built with **Rails 8**, **PostgreSQL**, and **Tailwind CSS**. No authentication — the feed is populated from seed data.

## Prerequisites

- Ruby 3.3+ (see `.ruby-version`)
- PostgreSQL (running locally)
- Node.js (for Tailwind CSS compilation)

## Setup

```bash
bin/setup
bin/rails db:seed
```

`bin/setup` installs gems, prepares the database, and builds Tailwind.

## Run

Use Foreman so Tailwind recompiles on change:

```bash
bin/dev
```

Open [http://localhost:3000](http://localhost:3000).

Alternatively, build CSS once and run Rails only:

```bash
bin/rails tailwindcss:build
bin/rails server
```

## What's included

- Stories row with gradient rings (seeded, non-interactive)
- Post feed with images, like counts, captions, and comments
- Active Storage for avatars, post images, and story covers

## Database

PostgreSQL databases:

- `instagram_clone_development`
- `instagram_clone_test`

Configure credentials in `config/database.yml` or via `ENV` if your local Postgres requires a username/password.

## Re-seed

```bash
bin/rails db:seed
```

Fixture images live in `db/seeds/fixtures/`.
