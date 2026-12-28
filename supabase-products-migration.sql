create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null check (length(trim(name)) between 1 and 120),
  category text not null check (length(trim(category)) between 1 and 60),
  description text not null default '',
  price integer check (price is null or price >= 0),
  image_url text,
  is_active boolean not null default false,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (category, name)
);

alter table public.products enable row level security;

drop policy if exists "products_public_read" on public.products;
create policy "products_public_read" on public.products
  for select to anon using (is_active = true);

drop policy if exists "products_staff_read" on public.products;
create policy "products_staff_read" on public.products
  for select to authenticated using (is_active = true or public.is_staff_admin());

drop policy if exists "products_admin_insert" on public.products;
create policy "products_admin_insert" on public.products
  for insert to authenticated with check (public.is_staff_admin());

drop policy if exists "products_admin_update" on public.products;
create policy "products_admin_update" on public.products
  for update to authenticated
  using (public.is_staff_admin())
  with check (public.is_staff_admin());

drop policy if exists "products_admin_delete" on public.products;
create policy "products_admin_delete" on public.products
  for delete to authenticated using (public.is_staff_admin());

revoke all on public.products from anon, authenticated;
grant select on public.products to anon, authenticated;
grant insert, update, delete on public.products to authenticated;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('ng-products', 'ng-products', true, 5242880, array['image/jpeg','image/png','image/webp'])
on conflict (id) do update set
  public = excluded.public,
  file_size_limit = excluded.file_size_limit,
  allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "ng_products_public_read" on storage.objects;
create policy "ng_products_public_read" on storage.objects
  for select to anon, authenticated using (bucket_id = 'ng-products');

drop policy if exists "ng_products_admin_insert" on storage.objects;
create policy "ng_products_admin_insert" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'ng-products' and public.is_staff_admin());

drop policy if exists "ng_products_admin_update" on storage.objects;
create policy "ng_products_admin_update" on storage.objects
  for update to authenticated
  using (bucket_id = 'ng-products' and public.is_staff_admin())
  with check (bucket_id = 'ng-products' and public.is_staff_admin());

drop policy if exists "ng_products_admin_delete" on storage.objects;
create policy "ng_products_admin_delete" on storage.objects
  for delete to authenticated
  using (bucket_id = 'ng-products' and public.is_staff_admin());

insert into public.products (name, category, description, is_active, sort_order)
values
  ('Carolina Herrera – Good Girl', 'Perfumes', 'Frasco con forma de zapato rojo y negro.', false, 10),
  ('Perfume negro cuadrado con cadena', 'Perfumes', 'Frasco negro; marca no identificada.', false, 20),
  ('Carolina Herrera – Bad Boy', 'Perfumes', 'Frasco con forma de rayo negro y dorado.', false, 30),
  ('Givenchy – Ange ou Démon Le Secret', 'Perfumes', 'Frasco facetado oscuro.', false, 40),
  ('Paco Rabanne – Invictus', 'Perfumes', 'Frasco con forma de trofeo celeste/turquesa.', false, 50),
  ('Carolina Herrera – 212 VIP', 'Perfumes', 'Frasco cilíndrico dorado.', false, 60),
  ('Perfume dorado texturado – línea Fame', 'Perfumes', 'Frasco tipo robot dorado, caja estampada.', false, 70),
  ('Paco Rabanne – 1 Million / 1 Million Intense (50 ml)', 'Perfumes', 'Frasco con forma de lingote dorado.', false, 80),
  ('Hairssime – Final FX Attitude Wax (100 g)', 'Ceras y pastas', 'Cera modeladora de efecto mate.', false, 10),
  ('Hairssime – Composer Styling Impact Paste', 'Ceras y pastas', 'Pasta para esculpir y texturizar con efecto mate.', false, 20),
  ('Brother Hood – Ceras', 'Ceras y pastas', 'Efecto mate. Aromas: melón, frutos rojos o chocolate. 100 g.', false, 30),
  ('Capilatis – Shampoo', 'Shampoo', '', false, 10),
  ('Bearlacci – Texturizador (presentación grande)', 'Polvos de textura', 'Polvo texturizador en presentación grande.', false, 10),
  ('Bearlacci – Texturizador (presentación chica)', 'Polvos de textura', 'Polvo texturizador en presentación chica.', false, 20),
  ('Yilho & Barbers – Texturizador (6 g)', 'Polvos de textura', 'Polvo mate de modelado capilar.', false, 30),
  ('Brother Hood (Men Care) – Beard Serum (30 ml)', 'Aceites para barba', 'Aceite acondicionador con vitamina E y aceite de jojoba.', false, 10)
on conflict (category, name) do nothing;
