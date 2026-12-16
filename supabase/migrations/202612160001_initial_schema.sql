-- PWD initial schema. All commerce records are virtual simulations only.
create extension if not exists pgcrypto;
create extension if not exists postgis with schema extensions;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  role text not null default 'user' check (role in ('user','admin')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.stores (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  name text not null,
  cuisine text not null,
  tagline text not null default '',
  story text not null default '',
  country_code char(2) not null default 'TW',
  city text not null default 'Nantou County',
  district text not null default 'Caotun Township',
  area text not null,
  address_hint text not null,
  location extensions.geography(Point, 4326),
  eta_min smallint not null default 20 check (eta_min > 0),
  eta_max smallint not null default 35 check (eta_max >= eta_min),
  delivery_fee integer not null default 0 check (delivery_fee >= 0),
  rating numeric(2,1) not null default 0 check (rating between 0 and 5),
  review_count integer not null default 0 check (review_count >= 0),
  price_level text not null default '$$',
  opening_hours jsonb not null default '{}'::jsonb,
  is_open boolean not null default true,
  is_published boolean not null default false,
  is_fictional boolean not null default true check (is_fictional = true),
  accent_color text not null default '#405b4c',
  cover_image_url text,
  logo_text text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists stores_location_gix on public.stores using gist(location);
create index if not exists stores_district_idx on public.stores(country_code, city, district, is_published);

create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  store_id uuid not null references public.stores(id) on delete cascade,
  name text not null,
  description text not null default '',
  price integer not null check (price >= 0),
  category text not null,
  image_url text,
  is_available boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists products_store_idx on public.products(store_id, is_available, sort_order);

create table if not exists public.product_options (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id) on delete cascade,
  group_name text not null,
  option_name text not null,
  price_delta integer not null default 0,
  is_required boolean not null default false,
  max_selections smallint not null default 1 check (max_selections > 0),
  sort_order integer not null default 0
);

create table if not exists public.favorites (
  user_id uuid not null references public.profiles(id) on delete cascade,
  store_id uuid not null references public.stores(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (user_id, store_id)
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  order_number text not null unique,
  user_id uuid references public.profiles(id) on delete set null,
  status text not null default 'placed' check (status in ('placed','accepted','preparing','on_the_way','completed','cancelled')),
  currency char(3) not null default 'TWD',
  subtotal integer not null check (subtotal >= 0),
  delivery_fee integer not null default 0 check (delivery_fee >= 0),
  total integer not null check (total = subtotal + delivery_fee),
  is_virtual boolean not null default true check (is_virtual = true),
  customer_note text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists orders_user_created_idx on public.orders(user_id, created_at desc);

create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders(id) on delete cascade,
  store_id uuid not null references public.stores(id),
  product_id uuid references public.products(id) on delete set null,
  product_name_snapshot text not null,
  unit_price_snapshot integer not null check (unit_price_snapshot >= 0),
  quantity integer not null check (quantity > 0),
  selected_options jsonb not null default '[]'::jsonb,
  line_total integer not null check (line_total = unit_price_snapshot * quantity)
);

create table if not exists public.delivery_simulations (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null unique references public.orders(id) on delete cascade,
  status text not null default 'queued' check (status in ('queued','moving','arrived','stopped')),
  route_geojson jsonb not null default '{}'::jsonb,
  progress_percent numeric(5,2) not null default 0 check (progress_percent between 0 and 100),
  simulated_position extensions.geography(Point, 4326),
  started_at timestamptz,
  completed_at timestamptz,
  updated_at timestamptz not null default now()
);

create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public
as $$
begin
  insert into public.profiles (id, display_name)
  values (new.id, coalesce(new.raw_user_meta_data ->> 'name', new.email))
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute procedure public.handle_new_user();

alter table public.profiles enable row level security;
alter table public.stores enable row level security;
alter table public.products enable row level security;
alter table public.product_options enable row level security;
alter table public.favorites enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;
alter table public.delivery_simulations enable row level security;

create policy "Users can read own profile" on public.profiles for select to authenticated using (auth.uid() = id);
create policy "Users can update own profile" on public.profiles for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);
create policy "Published fictional stores are public" on public.stores for select to anon, authenticated using (is_published = true);
create policy "Available products of published stores are public" on public.products for select to anon, authenticated using (is_available = true and exists (select 1 from public.stores s where s.id = store_id and s.is_published = true));
create policy "Options of available products are public" on public.product_options for select to anon, authenticated using (exists (select 1 from public.products p join public.stores s on s.id = p.store_id where p.id = product_id and p.is_available = true and s.is_published = true));
create policy "Users manage own favorites" on public.favorites for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Users read own orders" on public.orders for select to authenticated using (auth.uid() = user_id);
create policy "Users read own order items" on public.order_items for select to authenticated using (exists (select 1 from public.orders o where o.id = order_id and o.user_id = auth.uid()));
create policy "Users read own delivery simulation" on public.delivery_simulations for select to authenticated using (exists (select 1 from public.orders o where o.id = order_id and o.user_id = auth.uid()));

-- Order creation and state changes must be implemented by trusted server-side code.
-- Do not expose service-role credentials to the browser. Never store payment data.
