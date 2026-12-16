# Parallel World Delivery (PWD)

**A fictional-world food delivery platform built on real-world geography.**

PWD is a virtual food-discovery and ordering experience set in Caotun Township, Nantou County, Taiwan. It features ten persistent fictional restaurants and eighty sample menu items.

> PWD orders are simulations only. No real food, payment, merchant fulfilment, or physical delivery is provided.

## Product principles
- Delivery-platform-first homepage; map exploration is a dedicated core experience.
- Fictional stores have persistent identities, locations, menus, and histories.
- Store locations are fictional and must not be confused with real businesses.
- Currency and prices are stored in TWD whole-dollar units.
- Sponsored placements must be separately labelled and must never impersonate fictional merchants.

## Technology
- Next.js App Router + TypeScript + React
- Supabase / PostgreSQL / PostGIS for the catalog and planned transactional features
- MapLibre GL JS is installed, but the current map view is still a visual placeholder; real map tiles and route simulation are not integrated yet.

## Current implementation status
- [x] Responsive storefront shell and navigation
- [x] Ten fictional Caotun store records and eighty menu items in Supabase
- [x] Store and product catalog reads from Supabase
- [x] Basic search, cuisine filters, store detail and menu display
- [x] Local-only cart quantity changes and simulated order history
- [ ] Persistent cart and favorites
- [ ] Single-store cart validation and product options
- [ ] Authentication and profile management
- [ ] Server-validated database orders and order lifecycle
- [ ] Real map tiles, geographic store points and courier route simulation
- [ ] Protected administration, analytics and automated tests

The authoritative current acceptance status and known blockers are tracked in [docs/MVP-ACCEPTANCE-CHECKLIST.md](docs/MVP-ACCEPTANCE-CHECKLIST.md). A deployed page is not considered feature-complete until its acceptance checks pass.

## Local development
Requirements: Node.js 20.9+ and npm.

```bash
npm install
npm run dev
```

Open http://localhost:3000.

## Environment
Copy .env.example to .env.local and configure the Supabase browser URL and publishable key for catalog access. Never expose a Supabase service-role key in a NEXT_PUBLIC_ variable or browser bundle.

## Database migration warning
The repository currently contains two incompatible initial-schema drafts. The deployed project was initialized from supabase/migrations/0001_initial_schema.sql, and the current seed and frontend are aligned to that schema. Do not run supabase/migrations/202612160001_initial_schema.sql against the existing project. It is an alternate draft, not a safe incremental migration. Reconcile and consolidate the schema before introducing further database migrations.

## Safety and trust
All initial restaurants, ratings, reviews, menus, and order activity are fictional demo content. Never use fictional storefronts to impersonate real businesses. Sponsored content must be clearly labelled.
