-- ========================================================
-- ARQUIVO: 04_dml_update_delete.sql
-- OBJETIVO: Manutenção e ciclo de vida dos dados
-- ========================================================

-- UPDATE 1: Analista aprova o bug de XSS e define o valor
UPDATE relatorio 
SET status = 'Pago', valor_bounty = 800.00 
WHERE titulo = 'XSS na Página de Perfil';

-- UPDATE 2: Bonificação de pontos para o pesquisador Neo
UPDATE pesquisador 
SET ranking_pontos = ranking_pontos + 100 
WHERE nickname = 'Neo_The_One';

-- UPDATE 3: Desativar um programa que estourou o budget (Soft Delete)
UPDATE programa 
SET ativo = 0 
WHERE id_programa = 2;

-- DELETE 1: Remover relatórios rejeitados/spam (Limpeza)
DELETE FROM relatorio 
WHERE status = 'Rejeitado';

-- DELETE 2: Pesquisador exclui a conta (Apaga da subclasse primeiro)
DELETE FROM pesquisador WHERE id_usuario = 3; 
-- DELETE 3: ...e depois da superclasse (Integridade)
DELETE FROM usuario WHERE id_usuario = 3;