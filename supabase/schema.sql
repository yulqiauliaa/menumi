-- =========================================================
-- Menumi - Skema Database (Fase 1)
-- Jalankan seluruh file ini di Supabase Dashboard > SQL Editor
-- =========================================================

-- ---------- Tabel bahan milik pengguna ----------
create table if not exists public.pantry_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  quantity numeric,
  unit text,
  created_at timestamptz not null default now()
);
create index if not exists pantry_items_user_id_idx on public.pantry_items(user_id);

-- ---------- Tabel resep (dikelola tim) ----------
create table if not exists public.recipes (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  description text,
  image_url text,
  cook_time int,
  servings int,
  steps text[] not null default '{}'
);

-- ---------- Tabel bahan setiap resep ----------
create table if not exists public.recipe_ingredients (
  id uuid primary key default gen_random_uuid(),
  recipe_id uuid not null references public.recipes(id) on delete cascade,
  name text not null,
  quantity_text text
);
create index if not exists recipe_ingredients_recipe_id_idx on public.recipe_ingredients(recipe_id);

-- ---------- Tabel jadwal makan ----------
create table if not exists public.meal_plans (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  recipe_id uuid not null references public.recipes(id) on delete cascade,
  date date not null,
  meal_type text not null check (meal_type in ('breakfast', 'lunch', 'dinner')),
  created_at timestamptz not null default now()
);
create index if not exists meal_plans_user_date_idx on public.meal_plans(user_id, date);

-- ---------- Tabel daftar belanja (fitur bonus, disiapkan dari awal) ----------
create table if not exists public.shopping_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  name text not null,
  is_checked boolean not null default false,
  created_at timestamptz not null default now()
);
create index if not exists shopping_items_user_id_idx on public.shopping_items(user_id);

-- =========================================================
-- Row Level Security: user hanya bisa mengakses datanya sendiri
-- =========================================================
alter table public.pantry_items enable row level security;
drop policy if exists "own pantry" on public.pantry_items;
create policy "own pantry" on public.pantry_items
  for all to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

alter table public.meal_plans enable row level security;
drop policy if exists "own meal plans" on public.meal_plans;
create policy "own meal plans" on public.meal_plans
  for all to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

alter table public.shopping_items enable row level security;
drop policy if exists "own shopping items" on public.shopping_items;
create policy "own shopping items" on public.shopping_items
  for all to authenticated
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

-- Resep & bahan resep hanya bisa DIBACA oleh user yang login
alter table public.recipes enable row level security;
drop policy if exists "read recipes" on public.recipes;
create policy "read recipes" on public.recipes
  for select to authenticated
  using (true);

alter table public.recipe_ingredients enable row level security;
drop policy if exists "read recipe ingredients" on public.recipe_ingredients;
create policy "read recipe ingredients" on public.recipe_ingredients
  for select to authenticated
  using (true);

-- =========================================================
-- Hapus akun (dipanggil dari Flutter: supabase.rpc('delete_user'))
-- Semua data user ikut terhapus karena "on delete cascade".
-- =========================================================
create or replace function public.delete_user()
returns void
language sql
security definer
set search_path = ''
as $$
  delete from auth.users where id = auth.uid();
$$;

revoke execute on function public.delete_user() from public, anon;
grant execute on function public.delete_user() to authenticated;
