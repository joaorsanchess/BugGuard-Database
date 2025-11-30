# 🛡️ BugGuard - Database Implementation

Este repositório contém a implementação física do Banco de Dados para a plataforma de Bug Bounty **BugGuard**.
Projeto desenvolvido como parte da disciplina de Modelagem de Banco de Dados (Unidade IV).

## 📋 Sobre o Projeto
O **BugGuard** conecta empresas que desejam testar sua segurança a pesquisadores (hackers éticos). O banco de dados gerencia:
- **Usuários:** Sistema de herança para Empresas e Pesquisadores.
- **Programas:** Escopos de teste definidos pelas empresas.
- **Relatórios:** Ciclo de vida das vulnerabilidades (Submissão -> Triagem -> Pagamento).

## 🛠️ Estrutura do Repositório

Os scripts SQL foram desenvolvidos e testados no **SQLiteStudio**. Eles devem ser executados na seguinte ordem para garantir a integridade referencial:

1.  `01_ddl_estrutura.sql`: Cria as tabelas, chaves primárias (PK) e estrangeiras (FK).
2.  `02_dml_insert.sql`: Popula o banco com dados fictícios de teste (Seed Data).
3.  `03_dml_select.sql`: Exemplos de consultas analíticas utilizando `JOIN`, `WHERE` e `Aggregation`.
4.  `04_dml_update_delete.sql`: Simulação de operações de manutenção (Aprovação de bugs, exclusão de contas).

## 🔍 Destaques da Implementação

- **Normalização:** Todas as tabelas estão na 3ª Forma Normal (3FN).
- **Integridade:** Uso estrito de Foreign Keys para evitar registros órfãos.
- **Segurança:** Campos sensíveis (como `budget_total`) definidos com tipos `DECIMAL` para precisão financeira.

---
*Desenvolvido por João Roberto Sanches.*