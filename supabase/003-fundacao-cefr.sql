begin;

create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

alter table public.modules add column if not exists cefr_level text
  check (cefr_level in ('pre_a1','a1','a2','b1','b2','c1','c2'));
alter table public.modules add column if not exists can_do text;
alter table public.modules add column if not exists estimated_hours integer default 0;

alter table public.lessons add column if not exists cefr_level text
  check (cefr_level in ('pre_a1','a1','a2','b1','b2','c1','c2'));
alter table public.lessons add column if not exists can_do text;
alter table public.lessons add column if not exists input_content text;
alter table public.lessons add column if not exists structure_content text;
alter table public.lessons add column if not exists explanation_pt text;
alter table public.lessons add column if not exists explanation_en text;

alter table public.user_progress add column if not exists score_history jsonb not null default '[]'::jsonb;

create table if not exists public.user_learning_state (
  user_id uuid primary key references auth.users(id) on delete cascade,
  cefr_level text not null default 'a1'
    check (cefr_level in ('pre_a1','a1','a2','b1','b2','c1','c2')),
  placement_completed boolean not null default false,
  placement_score integer default 0,
  current_module_id uuid references public.modules(id) on delete set null,
  current_lesson_id uuid references public.lessons(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.user_learning_state enable row level security;

drop policy if exists "Users can read own learning state" on public.user_learning_state;
create policy "Users can read own learning state"
on public.user_learning_state for select to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert own learning state" on public.user_learning_state;
create policy "Users can insert own learning state"
on public.user_learning_state for insert to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update own learning state" on public.user_learning_state;
create policy "Users can update own learning state"
on public.user_learning_state for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users can delete own learning state" on public.user_learning_state;
create policy "Users can delete own learning state"
on public.user_learning_state for delete to authenticated
using (auth.uid() = user_id);

grant all on public.user_learning_state to authenticated;

drop trigger if exists user_learning_state_set_updated_at on public.user_learning_state;
create trigger user_learning_state_set_updated_at
before update on public.user_learning_state
for each row execute function public.set_updated_at();

update public.modules set cefr_level = 'a1', estimated_hours = 50,
  can_do = 'Apresentar-se e interagir de forma simples em situacoes basicas.'
where id = '10000000-0000-0000-0000-000000000001';

update public.modules set cefr_level = 'a1', estimated_hours = 50,
  can_do = 'Cumprimentar, pedir informacoes e fazer pedidos simples.'
where id = '10000000-0000-0000-0000-000000000002';

update public.modules set cefr_level = 'a2', estimated_hours = 75,
  can_do = 'Descrever passado e planos futuros de forma simples.'
where id = '10000000-0000-0000-0000-000000000003';

update public.modules set cefr_level = 'a2', estimated_hours = 75,
  can_do = 'Lidar com situacoes praticas de trabalho e viagem.'
where id = '10000000-0000-0000-0000-000000000004';

update public.lessons l
set cefr_level = m.cefr_level,
    explanation_pt = coalesce(l.explanation_pt, l.description)
from public.modules m
where l.module_id = m.id;

commit;
