-- Applied 28 Nov 2026 to the UNBOUGHT Supabase project as migration "inspirewire_launch_signups".
-- InspireWire.me launch sign-ups, in a table of their own. The site's public (publishable) key may add a row, never read, change or delete one.
create table public.inspirewire_launch_signups (
  id bigint generated always as identity primary key,
  email text not null check (email = lower(email) and length(email) <= 320 and email ~ '^[^\s@]+@[^\s@]+\.[^\s@]{2,}$'),
  source text not null default 'inspirewire.me' check (length(source) <= 64),
  created_at timestamptz not null default now(),
  constraint inspirewire_launch_signups_email_key unique (email)
);
comment on table public.inspirewire_launch_signups is 'InspireWire.me (Story Pipeline) launch sign-ups. Not part of unbought. The site''s public key may only add a row (email, source); it can never read, change or delete one.';
alter table public.inspirewire_launch_signups enable row level security;
revoke all on public.inspirewire_launch_signups from anon, authenticated;
grant insert (email, source) on public.inspirewire_launch_signups to anon;
create policy "inspirewire site can sign up" on public.inspirewire_launch_signups for insert to anon with check (source = 'inspirewire.me');
