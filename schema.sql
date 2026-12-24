begin;
create table if not exists public.workspaces (
 user_id uuid primary key references auth.users(id) on delete cascade,
 projects jsonb not null default '[]'::jsonb check (jsonb_typeof(projects) = 'array'),
 revision bigint not null default 1 check (revision > 0)
);
alter table public.workspaces enable row level security;
revoke all on public.workspaces from public, anon, authenticated;
grant select, insert, update on public.workspaces to authenticated;
create policy "read own workspace" on public.workspaces for select to authenticated using ((select auth.uid()) = user_id);
create policy "insert own workspace" on public.workspaces for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "update own workspace" on public.workspaces for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
commit;