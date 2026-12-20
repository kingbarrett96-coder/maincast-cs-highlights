-- Maincast CS Highlights: initial database schema
-- Run this file in Supabase SQL Editor as the project owner.

create extension if not exists pgcrypto;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.admin_users enable row level security;
revoke all on public.admin_users from anon, authenticated;

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.admin_users
    where user_id = auth.uid()
  );
$$;

revoke all on function public.is_admin() from public;
grant execute on function public.is_admin() to anon, authenticated;

create table if not exists public.clips (
  id uuid primary key default gen_random_uuid(),
  day smallint not null unique check (day between 1 and 31),
  title text not null default '',
  description text not null default '',
  source_type text not null default 'twitch'
    check (source_type in ('twitch', 'youtube', 'mp4', 'link')),
  source_url text not null default '',
  available_at timestamptz,
  is_hidden boolean not null default false,
  requires_code boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.clips enable row level security;

grant select on public.clips to anon, authenticated;
grant insert, update, delete on public.clips to authenticated;

drop policy if exists "Public can read released clips" on public.clips;
create policy "Public can read released clips"
on public.clips for select
to anon, authenticated
using (
  public.is_admin()
  or (
    is_hidden = false
    and requires_code = false
    and (available_at is null or available_at <= now())
  )
);

drop policy if exists "Admins can insert clips" on public.clips;
create policy "Admins can insert clips"
on public.clips for insert
to authenticated
with check (public.is_admin());

drop policy if exists "Admins can update clips" on public.clips;
create policy "Admins can update clips"
on public.clips for update
to authenticated
using (public.is_admin())
with check (public.is_admin());

drop policy if exists "Admins can delete clips" on public.clips;
create policy "Admins can delete clips"
on public.clips for delete
to authenticated
using (public.is_admin());

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists clips_set_updated_at on public.clips;
create trigger clips_set_updated_at
before update on public.clips
for each row execute function public.set_updated_at();

-- Keep private access-code hashes away from public read access.
create schema if not exists private;
revoke all on schema private from public, anon, authenticated;
grant usage on schema private to authenticated;

create table if not exists private.clip_access_codes (
  day smallint primary key references public.clips(day) on delete cascade,
  code_hash text not null,
  updated_at timestamptz not null default now()
);
alter table private.clip_access_codes enable row level security;
grant select, insert, update, delete on private.clip_access_codes to authenticated;

drop policy if exists "Admins manage clip access codes" on private.clip_access_codes;
create policy "Admins manage clip access codes"
on private.clip_access_codes for all
to authenticated
using (public.is_admin())
with check (public.is_admin());

-- Create the 31 calendar slots. Fill titles, descriptions and URLs in the admin UI later.
insert into public.clips (day, title)
select n, 'День ' || lpad(n::text, 2, '0')
from generate_series(1, 31) as n
on conflict (day) do nothing;
