create table if not exists public.user_learning_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  cefr_level text not null default 'a1',
  placement_completed boolean not null default false,
  placement_score integer default 0,
  current_module_id uuid,
  current_lesson_id uuid,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.user_learning_state enable row level security;

drop policy if exists "uls_select" on public.user_learning_state;
create policy "uls_select" on public.user_learning_state
for select to authenticated using (auth.uid() = user_id);

drop policy if exists "uls_insert" on public.user_learning_state;
create policy "uls_insert" on public.user_learning_state
for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "uls_update" on public.user_learning_state;
create policy "uls_update" on public.user_learning_state
for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "uls_delete" on public.user_learning_state;
create policy "uls_delete" on public.user_learning_state
for delete to authenticated using (auth.uid() = user_id);

grant all on public.user_learning_state to authenticated;

alter table public.user_progress add column if not exists score_history jsonb not null default '[]'::jsonb;

notify pgrst, 'reload schema';
