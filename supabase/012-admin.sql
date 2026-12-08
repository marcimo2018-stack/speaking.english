begin;

create table if not exists public.admin_users (
  user_id uuid primary key references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

alter table public.admin_users enable row level security;

drop policy if exists "Users can read own admin flag" on public.admin_users;
create policy "Users can read own admin flag"
on public.admin_users for select to authenticated
using (auth.uid() = user_id);

grant select on public.admin_users to authenticated;

drop policy if exists "Admins insert modules" on public.modules;
create policy "Admins insert modules" on public.modules for insert to authenticated
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins update modules" on public.modules;
create policy "Admins update modules" on public.modules for update to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins delete modules" on public.modules;
create policy "Admins delete modules" on public.modules for delete to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins insert lessons" on public.lessons;
create policy "Admins insert lessons" on public.lessons for insert to authenticated
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins update lessons" on public.lessons;
create policy "Admins update lessons" on public.lessons for update to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins delete lessons" on public.lessons;
create policy "Admins delete lessons" on public.lessons for delete to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins insert exercises" on public.exercises;
create policy "Admins insert exercises" on public.exercises for insert to authenticated
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins update exercises" on public.exercises;
create policy "Admins update exercises" on public.exercises for update to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()))
with check (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "Admins delete exercises" on public.exercises;
create policy "Admins delete exercises" on public.exercises for delete to authenticated
using (exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

insert into public.admin_users (user_id)
select id from auth.users where email = 'marcimo2018@gmail.com'
on conflict (user_id) do nothing;

notify pgrst, 'reload schema';

commit;