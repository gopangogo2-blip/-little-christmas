create table if not exists public.christmas_cards (
  id text primary key,
  config jsonb not null,
  created_at timestamptz not null default now()
);
alter table public.christmas_cards enable row level security;
-- Public read/write is suitable only for a demo. Before production, add rate limiting,
-- validation, abuse protection and policies appropriate to your application.
create policy "public can read cards" on public.christmas_cards for select using (true);
create policy "public can create cards" on public.christmas_cards for insert with check (true);
create policy "public can update cards" on public.christmas_cards for update using (true) with check (true);
