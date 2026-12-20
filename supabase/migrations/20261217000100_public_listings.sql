create table public.listings (
  id uuid primary key default gen_random_uuid(),
  title text not null check (length(trim(title)) > 0),
  description text not null default '',
  is_published boolean not null default false
);

alter table public.listings enable row level security;
revoke all on public.listings from public, anon, authenticated;
grant select (id, title, description, is_published)
  on public.listings to anon, authenticated;

create policy "Read published listings"
  on public.listings for select
  to anon, authenticated
  using (is_published);
