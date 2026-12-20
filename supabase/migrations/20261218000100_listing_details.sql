alter table public.listings
  add column photo_urls text[] not null default '{}',
  add column price numeric(12,2) check (price >= 0 and price <> 'NaN'::numeric),
  add column currency text check (currency ~ '^[A-Z]{3}$'),
  add column rating numeric(2,1) check (rating between 0 and 5),
  add constraint listing_price_currency_pair
    check ((price is null) = (currency is null));

grant select (photo_urls, price, currency, rating)
  on public.listings to anon, authenticated;
