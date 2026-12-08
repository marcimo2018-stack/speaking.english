begin;

create or replace function public.ai_admin_get()
returns json
language plpgsql
security definer
set search_path = public
as $$
begin
  if not exists (select 1 from admin_users where user_id = auth.uid()) then
    raise exception 'apenas administradores';
  end if;

  return (
    select json_build_object(
      'provider', provider, 'model', model, 'base_url', base_url,
      'key_hint', key_hint, 'updated_at', updated_at
    ) from ai_settings where id = 1
  );
end;
$$;

create or replace function public.ai_admin_set(
  p_provider text, p_model text, p_base_url text, p_enc text, p_hint text
)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  if not exists (select 1 from admin_users where user_id = auth.uid()) then
    raise exception 'apenas administradores';
  end if;

  insert into ai_settings (id, provider, model, base_url, api_key_enc, key_hint, updated_by, updated_at)
  values (1, p_provider, p_model, p_base_url, p_enc, p_hint, auth.uid(), now())
  on conflict (id) do update
  set provider = excluded.provider,
      model = excluded.model,
      base_url = excluded.base_url,
      api_key_enc = excluded.api_key_enc,
      key_hint = excluded.key_hint,
      updated_by = excluded.updated_by,
      updated_at = now();
end;
$$;

create or replace function public.ai_runtime()
returns json
language plpgsql
security definer
set search_path = public
as $$
begin
  return (
    select json_build_object(
      'provider', provider, 'model', model,
      'base_url', base_url, 'api_key_enc', api_key_enc
    ) from ai_settings where id = 1
  );
end;
$$;

revoke all on function public.ai_admin_get() from public, anon;
revoke all on function public.ai_admin_set(text,text,text,text,text) from public, anon;

grant execute on function public.ai_admin_get() to authenticated;
grant execute on function public.ai_admin_set(text,text,text,text,text) to authenticated;
grant execute on function public.ai_runtime() to authenticated, anon, service_role;

notify pgrst, 'reload schema';

commit;