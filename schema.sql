-- Supabase → SQL Editor → colle tout → Run
create table if not exists vault(
  k text primary key,
  data jsonb not null default '[]',
  updated_at timestamptz default now()
);
alter table vault enable row level security;  -- aucune règle : la table n'est lisible que via les 2 fonctions ci-dessous

create or replace function vault_get(p_k text) returns jsonb
language sql security definer set search_path = public as
$$ select coalesce((select data from vault where k = p_k), '[]'::jsonb) $$;

create or replace function vault_set(p_k text, p_data jsonb) returns void
language sql security definer set search_path = public as
$$ insert into vault(k, data, updated_at) values (p_k, p_data, now())
   on conflict (k) do update set data = excluded.data, updated_at = now() $$;

grant execute on function vault_get(text), vault_set(text, jsonb) to anon;
