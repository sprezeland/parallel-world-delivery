# PWD MVP Roadmap

## Milestone 1 — Storefront foundation
- Responsive Next.js application shell
- Ten fictional Caotun stores and eight initial menu items per store
- Search by store, cuisine, area, and menu item
- Cuisine category filters
- Store details and menu browsing
- Add/remove cart quantities and calculate subtotal + simulated delivery fee
- Create a clearly labelled virtual order and show local order history

## Milestone 2 — Persistence and accounts
- Supabase Auth and PostgreSQL
- User profiles, favourites, orders, immutable order-item price snapshots
- Row Level Security and server-side validation
- Re-login persistence across devices

## Milestone 3 — Geographic experience
- MapLibre map with a commercially licensed tile provider
- Fictional store markers in Caotun neighbourhood areas
- Viewport and nearby search endpoints using PostGIS
- Route simulation on road geometry; no real courier dispatch

## Milestone 4 — Administration
- Protected admin roles
- Store and menu CRUD, availability controls
- Virtual order state management
- Basic analytics and content review

## Milestone 5 — Production readiness
- Automated unit, integration, and browser tests
- Error monitoring, backups, rate limiting, security review
- Deployment and operational documentation

## Acceptance journey
1. Open on a phone and see the Caotun store collection.
2. Search for ramen and find 山嵐拉麵.
3. Open the store and add a menu item.
4. Review cart quantities and totals.
5. Create a virtual order with no payment.
6. See the order in order history.
7. Later milestones add login persistence and simulated courier tracking.

## Explicit exclusions
No real payment, card collection, actual food preparation, physical delivery, or implication that a fictional store is a real merchant.
