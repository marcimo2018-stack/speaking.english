insert into storage.buckets (id, name, public)
values ('audios', 'audios', true)
on conflict (id) do nothing;

drop policy if exists "audios leitura publica" on storage.objects;
create policy "audios leitura publica" on storage.objects
for select to anon, authenticated
using (bucket_id = 'audios');

drop policy if exists "admin envia audios" on storage.objects;
create policy "admin envia audios" on storage.objects
for insert to authenticated
with check (bucket_id = 'audios' and exists (select 1 from public.admin_users a where a.user_id = auth.uid()));

drop policy if exists "admin atualiza audios" on storage.objects;
create policy "admin atualiza audios" on storage.objects
for update to authenticated
using (bucket_id = 'audios' and exists (select 1 from public.admin_users a where a.user_id = auth.uid()));