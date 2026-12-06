-- Painel de Graduação · Agência NP
-- Rode no Supabase: SQL Editor → New query → cole tudo → Run

create table if not exists public.graduacao_diarios (
  id         bigint generated always as identity primary key,
  criador    text    not null,          -- @ do criador
  data       date    not null,          -- dia da atualização
  diamantes  integer not null,          -- total ACUMULADO no período até esse dia
  unique (criador, data)
);

alter table public.graduacao_diarios enable row level security;

-- Qualquer pessoa pode LER (a página é pública); só você, logado no painel do Supabase, escreve.
drop policy if exists "leitura publica" on public.graduacao_diarios;
create policy "leitura publica" on public.graduacao_diarios
  for select to anon using (true);
