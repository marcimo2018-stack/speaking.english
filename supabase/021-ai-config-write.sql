create table if not exists public.ai_runtime_config (
  id integer primary key default 1 check (id = 1),
  provider text not null default 'gemini',
  model text not null default 'gemini-2.5-flash',
  base_url text,
  api_key_enc text,
  key_hint text,
  updated_at timestamptz not null default now()
);

alter table public.ai_runtime_config enable row level security;

drop policy if exists "leitura do config cifrado" on public.ai_runtime_config;
create policy "leitura do config cifrado" on public.ai_runtime_config
for select to anon, authenticated using (true);

drop policy if exists "admin insere config" on public.ai_runtime_config;
create policy "admin insere config" on public.ai_runtime_config
for insert to authenticated
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "admin atualiza config" on public.ai_runtime_config;
create policy "admin atualiza config" on public.ai_runtime_config
for update to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

grant select on public.ai_runtime_config to anon, authenticated;
grant insert, update on public.ai_runtime_config to authenticated;