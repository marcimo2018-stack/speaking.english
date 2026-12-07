create extension if not exists pgcrypto;

create table if not exists public.modules (
  id uuid primary key default gen_random_uuid(),
  slug text unique not null,
  title text not null,
  description text,
  track text not null default 'grammar' check (track in ('grammar','conversation')),
  position integer not null default 0,
  published boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.lessons (
  id uuid primary key default gen_random_uuid(),
  module_id uuid not null references public.modules(id) on delete cascade,
  slug text unique not null,
  title text not null,
  description text,
  position integer not null default 0,
  published boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.exercises (
  id uuid primary key default gen_random_uuid(),
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  type text not null check (type in ('drag_drop','dictation','pronunciation')),
  title text not null,
  instructions text,
  difficulty integer not null default 1 check (difficulty between 1 and 5),
  position integer not null default 0,
  data jsonb not null,
  published boolean not null default true,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.user_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  exercise_id uuid not null references public.exercises(id) on delete cascade,
  completed boolean not null default false,
  score integer not null default 0 check (score between 0 and 100),
  attempts integer not null default 0,
  last_result jsonb,
  last_attempt_at timestamptz,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (user_id, exercise_id)
);

create or replace function public.set_updated_at()
returns trigger language plpgsql as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists modules_set_updated_at on public.modules;
create trigger modules_set_updated_at before update on public.modules
for each row execute function public.set_updated_at();

drop trigger if exists lessons_set_updated_at on public.lessons;
create trigger lessons_set_updated_at before update on public.lessons
for each row execute function public.set_updated_at();

drop trigger if exists exercises_set_updated_at on public.exercises;
create trigger exercises_set_updated_at before update on public.exercises
for each row execute function public.set_updated_at();

drop trigger if exists user_progress_set_updated_at on public.user_progress;
create trigger user_progress_set_updated_at before update on public.user_progress
for each row execute function public.set_updated_at();

alter table public.modules enable row level security;
alter table public.lessons enable row level security;
alter table public.exercises enable row level security;
alter table public.user_progress enable row level security;

drop policy if exists "Public can read modules" on public.modules;
create policy "Public can read modules" on public.modules
for select to anon, authenticated using (published = true);

drop policy if exists "Public can read lessons" on public.lessons;
create policy "Public can read lessons" on public.lessons
for select to anon, authenticated using (published = true);

drop policy if exists "Public can read exercises" on public.exercises;
create policy "Public can read exercises" on public.exercises
for select to anon, authenticated using (published = true);

drop policy if exists "Users can read own progress" on public.user_progress;
create policy "Users can read own progress" on public.user_progress
for select to authenticated using (auth.uid() = user_id);

drop policy if exists "Users can insert own progress" on public.user_progress;
create policy "Users can insert own progress" on public.user_progress
for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "Users can update own progress" on public.user_progress;
create policy "Users can update own progress" on public.user_progress
for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

drop policy if exists "Users can delete own progress" on public.user_progress;
create policy "Users can delete own progress" on public.user_progress
for delete to authenticated using (auth.uid() = user_id);

grant usage on schema public to anon, authenticated;
grant select on public.modules to anon, authenticated;
grant select on public.lessons to anon, authenticated;
grant select on public.exercises to anon, authenticated;
grant all on public.user_progress to authenticated;

insert into public.modules (id, slug, title, description, track, position, published)
values
  ('10000000-0000-0000-0000-000000000001','gramatica-simplificada','Gramatica Simplificada','Modulo inicial de gramatica.','grammar',1,true),
  ('10000000-0000-0000-0000-000000000002','conversacao-pratica','Conversacao Pratica','Modulo inicial de conversacao.','conversation',2,true),
  ('10000000-0000-0000-0000-000000000003','gramatica-passado-futuro','Passado e Futuro Simples','Passado e futuro.','grammar',3,true),
  ('10000000-0000-0000-0000-000000000004','conversacao-dia-a-dia','Conversacao do Dia a Dia','Situacoes reais.','conversation',4,true)
on conflict (id) do nothing;

insert into public.lessons (id, module_id, slug, title, description, position, published)
values
  ('20000000-0000-0000-0000-000000000101','10000000-0000-0000-0000-000000000001','verbo-to-be','Verbo To Be','Aprenda am, is, are.',1,true),
  ('20000000-0000-0000-0000-000000000102','10000000-0000-0000-0000-000000000001','simple-present','Simple Present','Rotinas e gostos.',2,true),
  ('20000000-0000-0000-0000-000000000201','10000000-0000-0000-0000-000000000002','saudacoes','Saudacoes','Cumprimentos.',1,true),
  ('20000000-0000-0000-0000-000000000202','10000000-0000-0000-0000-000000000002','comida-e-pedidos','Comida e pedidos','Pedidos simples.',2,true)
on conflict (id) do nothing;

insert into public.exercises (id, lesson_id, type, title, instructions, difficulty, position, data, published)
values
  ('30000000-0000-0000-0000-000000000101','20000000-0000-0000-0000-000000000101','drag_drop','Monte a frase','Arraste as palavras.',1,1,'{"prompt":"Eu estou feliz.","answer":"I am happy","answerWords":["I","am","happy"],"wordBank":["am","I","happy","is","You","sad"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000102','20000000-0000-0000-0000-000000000101','dictation','Ditado','Ouça e escreva.',1,2,'{"prompt":"Ouça e escreva exatamente em ingles.","text":"I am happy.","translation":"Eu estou feliz."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000103','20000000-0000-0000-0000-000000000101','pronunciation','Pronuncia','Fale a frase.',1,3,'{"phrase":"I am happy.","translation":"Eu estou feliz.","hint":"ai em re-pi"}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000104','20000000-0000-0000-0000-000000000102','drag_drop','Monte a frase','Arraste as palavras.',1,1,'{"prompt":"Ela gosta de cafe.","answer":"She likes coffee","answerWords":["She","likes","coffee"],"wordBank":["likes","She","coffee","like","He","tea"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000105','20000000-0000-0000-0000-000000000102','dictation','Ditado','Ouça e escreva.',1,2,'{"prompt":"Ouça e escreva exatamente em ingles.","text":"She likes coffee.","translation":"Ela gosta de cafe."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000106','20000000-0000-0000-0000-000000000102','pronunciation','Pronuncia','Fale a frase.',1,3,'{"phrase":"She likes coffee.","translation":"Ela gosta de cafe.","hint":"xi laiks co-fi"}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000201','20000000-0000-0000-0000-000000000201','drag_drop','Monte a saudacao','Arraste as palavras.',1,1,'{"prompt":"Ola, como voce esta?","answer":"Hello how are you","answerWords":["Hello","how","are","you"],"wordBank":["how","Hello","you","are","Good","night"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000202','20000000-0000-0000-0000-000000000201','dictation','Ditado','Ouça e escreva.',1,2,'{"prompt":"Ouça e escreva exatamente em ingles.","text":"Hello. How are you?","translation":"Ola. Como voce esta?"}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000203','20000000-0000-0000-0000-000000000201','pronunciation','Pronuncia','Fale a frase.',1,3,'{"phrase":"Nice to meet you.","translation":"Prazer em conhecer voce.","hint":"nais tu mit iu"}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000204','20000000-0000-0000-0000-000000000202','drag_drop','Monte o pedido','Arraste as palavras.',1,1,'{"prompt":"Eu quero agua, por favor.","answer":"I want water please","answerWords":["I","want","water","please"],"wordBank":["want","I","please","water","coffee","need"]}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000205','20000000-0000-0000-0000-000000000202','dictation','Ditado','Ouça e escreva.',1,2,'{"prompt":"Ouça e escreva exatamente em ingles.","text":"I want water, please.","translation":"Eu quero agua, por favor."}'::jsonb,true),
  ('30000000-0000-0000-0000-000000000206','20000000-0000-0000-0000-000000000202','pronunciation','Pronuncia','Fale a frase.',2,3,'{"phrase":"Can I have coffee, please?","translation":"Posso tomar um cafe, por favor?","hint":"can ai rev co-fi plis"}'::jsonb,true)
on conflict (id) do nothing;

notify pgrst, 'reload schema';
