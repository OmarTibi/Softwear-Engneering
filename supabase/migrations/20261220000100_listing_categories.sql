alter table public.listings
  add column category text check (
    category = btrim(category) and char_length(category) between 1 and 60
  );

-- The existing published-only policy also applies to this column.
grant select (category) on public.listings to anon, authenticated;
