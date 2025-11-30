-- ========================================================
-- PROJETO: BugGuard (Bug Bounty Platform)
-- ARQUIVO: 01_ddl_estrutura.sql
-- DESCRIÇÃO: Criação da estrutura do banco de dados (Tabelas e Chaves)
-- ========================================================

-- 1. Tabela USUARIO (Superclasse)
CREATE TABLE usuario (
    id_usuario INTEGER PRIMARY KEY AUTOINCREMENT,
    email VARCHAR(255) NOT NULL UNIQUE,
    senha_hash VARCHAR(255) NOT NULL,
    data_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 2. Tabela PESQUISADOR (Subclasse 1:1)
CREATE TABLE pesquisador (
    id_usuario INTEGER PRIMARY KEY,
    nickname VARCHAR(50) UNIQUE NOT NULL,
    ranking_pontos INTEGER DEFAULT 0,
    carteira_saldo DECIMAL(10,2) DEFAULT 0.00,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

-- 3. Tabela EMPRESA (Subclasse 1:1)
CREATE TABLE empresa (
    id_usuario INTEGER PRIMARY KEY,
    razao_social VARCHAR(100) NOT NULL,
    cnpj VARCHAR(14) UNIQUE NOT NULL,
    FOREIGN KEY (id_usuario) REFERENCES usuario(id_usuario)
);

-- 4. Tabela PROGRAMA (1 Empresa : N Programas)
CREATE TABLE programa (
    id_programa INTEGER PRIMARY KEY AUTOINCREMENT,
    id_empresa INTEGER NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    budget_total DECIMAL(10,2),
    ativo BOOLEAN DEFAULT 1,
    FOREIGN KEY (id_empresa) REFERENCES empresa(id_usuario)
);

-- 5. Tabela RELATORIO (Core do sistema)
CREATE TABLE relatorio (
    id_relatorio INTEGER PRIMARY KEY AUTOINCREMENT,
    id_pesquisador INTEGER NOT NULL,
    id_programa INTEGER NOT NULL,
    titulo VARCHAR(100) NOT NULL,
    descricao TEXT,
    status VARCHAR(20) DEFAULT 'Novo', -- Novo, Triagem, Pago
    valor_bounty DECIMAL(10,2),
    data_submissao DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_pesquisador) REFERENCES pesquisador(id_usuario),
    FOREIGN KEY (id_programa) REFERENCES programa(id_programa)
);