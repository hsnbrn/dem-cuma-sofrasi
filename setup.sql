create table public.dem_orders (
 id uuid primary key default gen_random_uuid(),
 created_at timestamptz not null default now(),
 meal_date date not null,
 name text not null check (length(btrim(name)) between 1 and 100),
 food text not null check (length(btrim(food)) between 1 and 1000),
 drink text not null default '' check (length(drink) <= 300),
 note text not null default '' check (length(note) <= 1000)
);
alter table public.dem_orders enable row level security;
revoke all on public.dem_orders from anon, authenticated;
grant insert (meal_date,name,food,drink,note) on public.dem_orders to anon;
grant select on public.dem_orders to authenticated;
create policy "Guest submits for next Friday" on public.dem_orders for insert to anon
with check (meal_date = ((now() at time zone 'Europe/Istanbul')::date + ((5 - extract(dow from now() at time zone 'Europe/Istanbul')::int + 7) % 7)));
create policy "Administrator reads orders" on public.dem_orders for select to authenticated
using ((select auth.jwt()->>'email') = 'ADMIN_EMAIL_BURAYA');