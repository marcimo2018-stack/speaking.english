insert into public.ai_runtime_config (id, provider, model, base_url, api_key_enc, key_hint, updated_at)
values (1, 'custom', 'qwen3.8-flash', 'https://token-plan.ap-southeast-1.maas.aliyuncs.com/compatible-mode/v1', 'CzNl0eHN0i7+jb6Q.xNx2IKchgmnRzg1N3GbZVxqu25OkItiuaS/qFhgLIzMnachYlPec7AqGfZKsdB6SjxXm7k4K/t6kNS+ENp+Ls1lmMbXsYPAnIhJCB7WN3yHOHNhy1Sk02SeT98SzUtwf692rqmd7sIqp/fxrx8jen112SCEtjt3NB+Hvh7MSiWTf', 'NHvg', now())
on conflict (id) do update set
  provider = excluded.provider,
  model = excluded.model,
  base_url = excluded.base_url,
  api_key_enc = excluded.api_key_enc,
  key_hint = excluded.key_hint,
  updated_at = now();
