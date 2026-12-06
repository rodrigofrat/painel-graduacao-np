create table public.graduacao_acessos (
  evento_id uuid primary key,
  visitante_id uuid not null,
  registrado_em timestamptz not null default now(),
  dia date generated always as ((registrado_em at time zone 'America/Sao_Paulo')::date) stored
);
create index graduacao_acessos_dia_visitante on public.graduacao_acessos (dia, visitante_id);
alter table public.graduacao_acessos enable row level security;
revoke all on public.graduacao_acessos from public, anon, authenticated;
grant insert (evento_id, visitante_id) on public.graduacao_acessos to anon, authenticated;
grant select, insert, update, delete on public.graduacao_acessos to service_role;
create policy graduacao_registrar_acesso on public.graduacao_acessos
  for insert to anon, authenticated
  with check (registrado_em = now());
create view public.graduacao_acessos_diarios
with (security_invoker = true) as
select dia as data, count(*) as acessos,
  count(distinct visitante_id) as visitantes
from public.graduacao_acessos
group by dia;
revoke all on public.graduacao_acessos_diarios from public, anon, authenticated;
grant select on public.graduacao_acessos_diarios to service_role;
comment on view public.graduacao_acessos_diarios is
  'Aberturas do painel e navegadores distintos por dia, em America/Sao_Paulo. Coleta iniciada em 06/12/2026. Visitantes usam identificador aleatório renovado diariamente.';
