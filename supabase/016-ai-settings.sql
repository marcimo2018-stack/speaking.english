begin;

create table if not exists public.ai_settings (
  id integer primary key default 1 check (id = 1),
  provider text not null default 'gemini',
  model text not null default 'gemini-2.5-flash',
  base_url text,
  api_key_enc text,
  key_hint text,
  updated_by uuid,
  updated_at timestamptz not null default now()
);

alter table public.ai_settings enable row level security;

revoke all on public.ai_settings from anon, authenticated;

drop policy if exists "no client access" on public.ai_settings;
create policy "no client access" on public.ai_settings
for all to anon, authenticated using (false) with check (false);

notify pgrst, 'reload schema';

commit;