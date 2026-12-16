# Connect the PWD app to Supabase

Supabase project reference: `omxxmazwkcyozgfomdpc`.

## 1. Apply the database migration

1. Open the Supabase project dashboard.
2. Open **SQL Editor** and choose **New query**.
3. Open `supabase/migrations/0001_initial_schema.sql` in this GitHub repository.
4. Copy the complete SQL into the SQL Editor and click **Run**.
5. Confirm the tables appear under **Table Editor**.

The migration creates profiles, stores, products, product options, favorites, virtual orders, order items, and delivery events. Row Level Security is enabled. Published catalog data is readable; private user data is restricted by ownership policies.

## 2. Get the public project key

In Supabase, open **Project Settings → API** (or **Connect**, depending on the dashboard layout). Copy:
- Project URL (already known: `https://omxxmazwkcyozgfomdpc.supabase.co`)
- Publishable key (older projects may label it the `anon` key)

Only the publishable/anon key is safe to use in browser code. Never expose the `service_role` key, database password, or secret API keys.

## 3. Environment variables

Copy `.env.example` to `.env.local` for local development, then replace the placeholder public key.

For deployment, add the same public variables in the hosting provider's environment-variable settings. Keep any service-role key server-only and do not commit `.env.local`.

## Important

This migration creates the secure database foundation. It does not seed the ten fictional restaurants yet, and the app still needs to be wired to these tables. Virtual orders are simulations only; no payments or physical delivery are enabled.
