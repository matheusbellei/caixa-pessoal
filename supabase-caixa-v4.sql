-- Caixa Pessoal — atualização 4 (dezembro de 2026)
-- Rode uma vez no SQL Editor do projeto do Supabase da Caixa, depois do supabase-caixa-v3.sql.
-- Pode rodar de novo sem problema. Nenhum dado é alterado.

-- 1) Itens na lixeira há mais de N dias pelo relógio do servidor (o do aparelho pode estar errado).
--    Respeita o RLS: cada conta só enxerga os próprios itens.
create or replace function public.caixa_lixeira_vencida(dias int)
  returns setof text language sql stable security invoker set search_path = '' as $$
  select id::text from public.caixa_itens
  where dados->>'excluidoEm' < to_char((now() - make_interval(days => dias)) at time zone 'utc', 'YYYY-MM-DD"T"HH24:MI:SS')
    and atualizado_em < now() - make_interval(days => dias)
$$;
revoke all on function public.caixa_lixeira_vencida(int) from public, anon;
grant execute on function public.caixa_lixeira_vencida(int) to authenticated;

-- 2) Tira permissões que sobravam: quem não entrou não tem nenhuma; quem entrou só lê e grava as próprias linhas
revoke all on public.caixa_itens, public.caixa_colunas, public.caixa_push from anon, authenticated;
grant select, insert, update, delete on public.caixa_itens, public.caixa_colunas, public.caixa_push to authenticated;
alter default privileges for role postgres in schema public revoke all on tables from anon, authenticated;

-- 3) Limite de 50 MB por arquivo
update storage.buckets set file_size_limit = 52428800 where id = 'caixa';
