# Parallel World Delivery (PWD)

**A fictional-world food delivery platform built on real-world geography.**

PWD lets people explore persistent AI-created fictional restaurants, browse menus, place virtual orders, and follow simulated couriers along real roads. The first launch area is **Caotun Township, Nantou County, Taiwan**, with ten fictional restaurants.

> PWD orders are simulations only. No real food, payment, merchant fulfilment, or physical delivery is provided.

## Product principles
- Delivery-platform-first homepage; map exploration is a dedicated core experience.
- Fictional stores have persistent identities, locations, menus, and histories.
- Store locations are fictional points within real geographic areas and must not be confused with real businesses.
- Currency and prices are stored in currency minor units (TWD has zero decimal places).
- Sponsored placements are planned as a separately labelled, extensible system.

## Technology
- Next.js App Router + TypeScript
- React
- MapLibre GL JS (map integration is being added in a later milestone)
- Supabase / PostgreSQL / PostGIS (database integration is a later milestone)

## Local development
Requirements: Node.js 20.9+ and npm.

```bash
npm install
npm run dev
```

Open http://localhost:3000.

## Environment
Copy `.env.example` to `.env.local` when configuring external services. The first UI milestone runs with local seed data and does not require credentials.

## Current scope
- [x] Project foundation and responsive storefront shell
- [x] Ten fictional Caotun store profiles and sample menus
- [ ] Persistent database, authentication, and favourites
- [ ] Cart validation and virtual checkout
- [ ] Virtual order history and status lifecycle
- [ ] Map exploration and simulated courier route
- [ ] Admin console and analytics
- [ ] Automated tests and deployment

## Safety and trust
All initial restaurants, ratings, reviews, menus, and order activity are fictional demo content. Never use fictional storefronts to impersonate real businesses. Sponsored content must be clearly labelled.
