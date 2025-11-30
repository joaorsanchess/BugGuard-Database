-- ========================================================
-- ARQUIVO: 03_dml_select.sql
-- OBJETIVO: Extrair inteligência dos dados (Relatórios)
-- ========================================================

-- CONSULTA 1: Listagem simples de pesquisadores (WHERE e ORDER BY)
SELECT nickname, ranking_pontos 
FROM pesquisador 
WHERE ranking_pontos > 1000 
ORDER BY ranking_pontos DESC;

-- CONSULTA 2: Relatório detalhado com JOIN (Quem achou o quê e onde?)
-- Unimos Relatório -> Pesquisador -> Programa
SELECT 
    r.titulo as Bug,
    r.status,
    p.nickname as Hacker,
    prog.titulo as Programa_Alvo
FROM relatorio r
JOIN pesquisador p ON r.id_pesquisador = p.id_usuario
JOIN programa prog ON r.id_programa = prog.id_programa;

-- CONSULTA 3: Métricas Financeiras (Aggregation SUM)
-- Quanto a empresa já gastou com bugs pagos?
SELECT SUM(valor_bounty) as Total_Pago_Bounties
FROM relatorio
WHERE status = 'Pago';