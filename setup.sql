-- Replace YOUR-USER-ID (after your first sign-in), then run the last statement.
create table public.progress (
  user_id uuid primary key references auth.users on delete cascade,
  name text,
  days jsonb not null default '{}',
  updated_at timestamptz not null default now()
);
alter table public.progress enable row level security;
grant select, insert, update on public.progress to authenticated;

create policy "read own" on public.progress for select to authenticated using (auth.uid() = user_id);
create policy "add own" on public.progress for insert to authenticated with check (auth.uid() = user_id);
create policy "edit own" on public.progress for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Run this one separately, with your real ID:
-- create policy "owner reads all" on public.progress for select to authenticated using (auth.uid() = 'YOUR-USER-ID');
