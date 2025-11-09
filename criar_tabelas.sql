-- Script para criação das tabelas do banco de dados
-- Adapte conforme seu SGBD (PostgreSQL, MySQL, SQL Server)

-- Exemplo de tabela para armazenar dados coletados
CREATE TABLE IF NOT EXISTS dados_coletados (
    id SERIAL PRIMARY KEY,
    data_coleta TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    origem VARCHAR(255),
    valor NUMERIC(10, 2),
    categoria VARCHAR(100),
    observacoes TEXT
);

-- Exemplo de tabela para métricas processadas
CREATE TABLE IF NOT EXISTS metricas_processadas (
    id SERIAL PRIMARY KEY,
    data_processamento TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    metrica VARCHAR(100),
    valor NUMERIC(10, 2),
    periodo VARCHAR(50)
);

-- Índices para melhorar performance das consultas
CREATE INDEX IF NOT EXISTS idx_data_coleta ON dados_coletados(data_coleta);
CREATE INDEX IF NOT EXISTS idx_categoria ON dados_coletados(categoria);

