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

grant select on public.ai_runtime_config to anon, authenticated;