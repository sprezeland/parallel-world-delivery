-- PWD initial schema for Supabase (PostgreSQL + PostGIS)
-- Virtual orders only: no payments or real-world fulfilment.

create extension if not exists pgcrypto;
create extension if not exists postgis with schema extensions;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  avatar_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.stores (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  cuisine text not null,
  description text not null default '',
  story text not null default '',
  address_label text not null,
  location extensions.geography(point, 4326),
  cover_image_url text,
  logo_url text,
  rating numeric(2,1) not null default 4.8 check (rating between 0 and 5),
  review_count integer not null default 0 check (review_count >= 0),
  delivery_fee integer not null default 0 check (delivery_fee >= 0),
  minimum_order integer not null default 0 check (minimum_order >= 0),
  estimated_prep_minutes integer not null default 20 check (estimated_prep_minutes > 0),
  opening_hours jsonb not null default '{}'::jsonb,
  is_open boolean not null default true,
  is_published boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists stores_location_gix on public.stores using gist (location);
create index if not exists stores_published_idx on public.stores (is_published, is_open);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  store_id uuid not null references public.stores(id) on delete cascade,
  category text not null default '人氣推薦',
  name text not null,
  description text not null default '',
  image_url text,
  price integer not null check (price >= 0),
  is_available boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists products_store_idx on public.products (store_id, is_available, sort_order);

create table if not exists public.product_options (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id) on delete cascade,
  name text not null,
  required boolean not null default false,
  max_selections integer not null default 1 check (max_selections > 0),
  choices jsonb not null default '[]'::jsonb,
  sort_order integer not null default 0
);

create table if not exists public.favorites (
  user_id uuid not null references auth.users(id) on delete cascade,
  store_id uuid not null references public.stores(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, store_id)
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  order_number text not null unique,
  user_id uuid not null references auth.users(id) on delete cascade,
  status text not null default 'placed'
    check (status in ('placed','accepted','preparing','picked_up','delivering','completed','cancelled')),
  subtotal integer not null check (subtotal >= 0),
  delivery_fee integer not null default 0 check (delivery_fee >= 0),
  total integer not null check (total >= 0),
  customer_note text not null default '',
  delivery_address_label text not null default '草屯鎮（虛擬配送）',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists orders_user_created_idx on public.orders (user_id, created_at desc);

create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders(id) on delete cascade,
  product_id uuid references public.products(id) on delete set null,
  store_name_snapshot text not null,
  product_name_snapshot text not null,
  unit_price integer not null check (unit_price >= 0),
  quantity integer not null check (quantity > 0),
  selected_options jsonb not null default '[]'::jsonb,
  line_total integer not null check (line_total >= 0)
);

create table if not exists public.delivery_events (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders(id) on delete cascade,
  status text not null,
  message text not null default '',
  latitude double precision,
  longitude double precision,
  created_at timestamptz not null default now()
);

create index if not exists delivery_events_order_idx on public.delivery_events (order_id, created_at);

-- Keep profile rows in sync with Supabase Auth.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
begin
  insert into public.profiles (id, display_name, avatar_url)
  values (
    new.id,
    coalesce(new.raw_user_meta_data ->> 'name', new.raw_user_meta_data ->> 'full_name'),
    new.raw_user_meta_data ->> 'avatar_url'
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute procedure public.handle_new_user();

-- Enable RLS on every exposed table.
alter table public.profiles enable row level security;
alter table public.stores enable row level security;
alter table public.products enable row level security;
alter table public.product_options enable row level security;
alter table public.favorites enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;
alter table public.delivery_events enable row level security;

-- Public catalog is readable, but only trusted server/admin processes should write it.
create policy "Published stores are readable" on public.stores
  for select to anon, authenticated using (is_published = true);
create policy "Available products in published stores are readable" on public.products
  for select to anon, authenticated using (
    is_available = true and exists (
      select 1 from public.stores s where s.id = store_id and s.is_published = true
    )
  );
create policy "Options for published products are readable" on public.product_options
  for select to anon, authenticated using (
    exists (
      select 1 from public.products p
      join public.stores s on s.id = p.store_id
      where p.id = product_id and p.is_available = true and s.is_published = true
    )
  );

create policy "Users can read own profile" on public.profiles
  for select to authenticated using (auth.uid() = id);
create policy "Users can update own profile" on public.profiles
  for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

create policy "Users can read own favorites" on public.favorites
  for select to authenticated using (auth.uid() = user_id);
create policy "Users can add own favorites" on public.favorites
  for insert to authenticated with check (auth.uid() = user_id);
create policy "Users can remove own favorites" on public.favorites
  for delete to authenticated using (auth.uid() = user_id);

create policy "Users can read own orders" on public.orders
  for select to authenticated using (auth.uid() = user_id);
-- Order creation will be performed by a trusted server endpoint that recalculates
-- prices from the catalog; clients cannot insert arbitrary totals directly.
create policy "Users can read items from own orders" on public.order_items
  for select to authenticated using (
    exists (select 1 from public.orders o where o.id = order_id and o.user_id = auth.uid())
  );
create policy "Users can read events from own orders" on public.delivery_events
  for select to authenticated using (
    exists (select 1 from public.orders o where o.id = order_id and o.user_id = auth.uid())
  );

-- Explicit grants: the project was configured not to grant API access automatically.
grant usage on schema public to anon, authenticated;
grant select on public.stores, public.products, public.product_options to anon, authenticated;
grant select, insert, update, delete on public.profiles, public.favorites to authenticated;
grant select on public.orders to authenticated;
grant select on public.order_items, public.delivery_events to authenticated;

comment on table public.orders is 'Virtual/simulated PWD orders only. No payment or physical fulfilment.';
