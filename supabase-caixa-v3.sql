-- Caixa Pessoal — atualização 3 (dezembro de 2026)
-- Rode uma vez no SQL Editor do projeto do Supabase da Caixa, depois do supabase-caixa-v2.sql.
-- Pode rodar de novo sem problema. Nenhum dado é alterado.

-- 1) A função dos avisos no celular usa o papel "service_role", que não tinha permissão de ler as tabelas
grant usage on schema public to service_role;
grant select on caixa_itens, caixa_colunas to service_role;
grant select, delete on caixa_push to service_role;

-- 2) "atualizado_em" passa a guardar a última gravação (antes ficava parado na data de criação)
create or replace function public.caixa_atualizado_em()
  returns trigger language plpgsql set search_path = '' as $$
begin
  new.atualizado_em := now();
  return new;
end $$;
revoke all on function public.caixa_atualizado_em() from public, anon, authenticated;

drop trigger if exists caixa_itens_atualizado on caixa_itens;
create trigger caixa_itens_atualizado before update on caixa_itens
  for each row execute function public.caixa_atualizado_em();
drop trigger if exists caixa_colunas_atualizado on caixa_colunas;
create trigger caixa_colunas_atualizado before update on caixa_colunas
  for each row execute function public.caixa_atualizado_em();
