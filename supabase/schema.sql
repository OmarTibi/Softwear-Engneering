-- Historical Sprint 1 schema kept for reference.
-- For database setup, use migrations/20261211000100_initial_profiles_and_auth.sql.
-- The migration includes the authenticated SELECT grant for profile reads.
-- Supabase Auth keeps credentials in auth.users; this table never stores passwords.

create table if not exists public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  account_type text not null default 'customer'
    check (account_type in ('customer', 'provider')),
  display_name text,
  created_at timestamptz not null default now()
);

alter table public.profiles enable row level security;

-- A signed-in user may read only their own profile.
-- There are intentionally NO insert/update/delete policies, so a client can never
-- grant itself a different account_type after registration.
drop policy if exists "Users can read their own profile" on public.profiles;
create policy "Users can read their own profile"
  on public.profiles
  for select
  to authenticated
  using (auth.uid() = id);

-- Create the linked profile row automatically when an account is registered.
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
declare
  requested_type text;
begin
  requested_type := coalesce(new.raw_user_meta_data ->> 'account_type', 'customer');
  if requested_type not in ('customer', 'provider') then
    requested_type := 'customer';
  end if;

  insert into public.profiles (id, account_type, display_name)
  values (
    new.id,
    requested_type,
    nullif(new.raw_user_meta_data ->> 'display_name', '')
  );
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();
