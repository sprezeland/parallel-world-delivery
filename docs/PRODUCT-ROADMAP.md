# PWD MVP Roadmap

The detailed, testable status of every feature is maintained in [MVP-ACCEPTANCE-CHECKLIST.md](MVP-ACCEPTANCE-CHECKLIST.md). Items are complete only after their acceptance checks pass.

## Milestone 1 — Storefront foundation
- [x] Responsive Next.js storefront shell
- [x] Ten fictional Caotun stores and eighty menu items loaded from Supabase
- [x] Basic store and menu search, cuisine filters, details and cart UI
- [ ] Verify all catalog, search, category and responsive behaviours
- [ ] Correct all catalogue taxonomy and availability edge cases

## Milestone 2 — Commerce foundation
- [ ] Reconcile and consolidate the database schema
- [ ] Persistent single-store cart
- [ ] Product options, modifiers and price calculation
- [ ] Supabase Auth, profiles and favorites
- [ ] Server-validated virtual order creation and immutable item snapshots
- [ ] Order history and legal status transitions

## Milestone 3 — Geographic experience
- [ ] MapLibre map with a commercially licensed tile provider
- [ ] Fictional store coordinates in Caotun, clearly labelled as fictional
- [ ] Nearby and viewport search using PostGIS
- [ ] Route simulation on road geometry; no real courier dispatch
- [ ] Virtual courier progress and delivery event timeline

## Milestone 4 — Administration
- [ ] Protected admin roles and server-side authorization
- [ ] Store and menu CRUD, availability controls
- [ ] Virtual order and courier simulation management
- [ ] Basic analytics and content review

## Milestone 5 — Production readiness
- [ ] CI for lint, typecheck and build
- [ ] Unit, integration and browser end-to-end tests
- [ ] Error monitoring, backups, rate limiting and security review
- [ ] Deployment and operational documentation

## Acceptance journey
1. Open on a phone and see the ten Caotun stores.
2. Search for ramen and find 山嵐拉麵.
3. Open the store and add a menu item with required options.
4. Review a single-store cart and validated totals.
5. Create a virtual database order with no payment.
6. See the order in persistent order history.
7. Track a simulated courier on the map.
8. Complete the virtual delivery and retain the order history after login.

## Explicit exclusions
No real payment, card collection, actual food preparation, physical delivery, or implication that a fictional store is a real merchant.
