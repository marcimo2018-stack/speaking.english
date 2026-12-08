grant select, insert, update, delete on public.modules to authenticated;
grant select, insert, update, delete on public.lessons to authenticated;
grant select, insert, update, delete on public.exercises to authenticated;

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