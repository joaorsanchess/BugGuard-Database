-- ========================================================
-- ARQUIVO: 02_dml_insert.sql
-- OBJETIVO: Povoar o banco com dados de teste (Seed Data)
-- ========================================================

-- 1. Inserindo Usuários Base (Misto de Empresas e Pesquisadores)
INSERT INTO usuario (email, senha_hash) VALUES 
('admin@techcorp.com', 'hash123'), -- ID 1 (Será Empresa)
('neo@matrix.com', 'hash456'),     -- ID 2 (Será Pesquisador)
('trinity@matrix.com', 'hash789'); -- ID 3 (Será Pesquisador)

-- 2. Especializando os Usuários (Herança)
INSERT INTO empresa (id_usuario, razao_social, cnpj) VALUES 
(1, 'TechCorp Solutions', '12345678000199');

INSERT INTO pesquisador (id_usuario, nickname, ranking_pontos) VALUES 
(2, 'Neo_The_One', 1500),
(3, 'Trinity_Hacker', 2000);

-- 3. Criando Programas de Bounty
INSERT INTO programa (id_empresa, titulo, budget_total) VALUES 
(1, 'TechCorp Public Program', 50000.00),
(1, 'TechCorp Private Alpha', 10000.00);

-- 4. Submissão de Relatórios (Bugs)
INSERT INTO relatorio (id_pesquisador, id_programa, titulo, status, valor_bounty) VALUES 
(2, 1, 'SQL Injection no Login', 'Pago', 1500.00),
(3, 1, 'XSS na Página de Perfil', 'Novo', NULL),
(2, 2, 'IDOR na API de Pagamentos', 'Triagem', NULL),
(3, 2, 'Remote Code Execution (RCE)', 'Pago', 5000.00);