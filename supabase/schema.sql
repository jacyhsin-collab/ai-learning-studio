create table public.learning_workspace (user_id uuid primary key references auth.users(id) on delete cascade, payload jsonb not null check(jsonb_typeof(payload)='object' and octet_length(payload::text)<=5000000), updated_at timestamptz not null default now());
alter table public.learning_workspace enable row level security;
revoke all on public.learning_workspace from public, anon, authenticated;
grant select,insert,update,delete on public.learning_workspace to authenticated;
create policy learning_owner on public.learning_workspace for all to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);
create table public.learning_api_access (user_id uuid primary key references auth.users(id) on delete cascade, enabled boolean not null default false);
alter table public.learning_api_access enable row level security;
revoke all on public.learning_api_access from public,anon,authenticated;
grant select,insert,update,delete on public.learning_api_access to service_role;