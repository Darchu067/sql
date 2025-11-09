-- Script para inserção de dados de exemplo
-- Adapte conforme seu SGBD (PostgreSQL, MySQL, SQL Server)

-- Inserir dados de exemplo na tabela dados_coletados
INSERT INTO dados_coletados (data_coleta, origem, valor, categoria, observacoes)
VALUES
    (CURRENT_TIMESTAMP, 'API Externa', 1500.50, 'Vendas', 'Dados coletados via n8n'),
    (CURRENT_TIMESTAMP, 'Webhook', 2300.75, 'Vendas', 'Dados coletados via n8n'),
    (CURRENT_TIMESTAMP, 'Arquivo CSV', 1800.25, 'Marketing', 'Dados coletados via n8n');

-- Inserir métricas processadas de exemplo
INSERT INTO metricas_processadas (data_processamento, metrica, valor, periodo)
VALUES
    (CURRENT_TIMESTAMP, 'Total Vendas', 5600.50, 'Mensal'),
    (CURRENT_TIMESTAMP, 'Média Diária', 186.68, 'Diário'),
    (CURRENT_TIMESTAMP, 'Crescimento', 15.5, 'Mensal');

