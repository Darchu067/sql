-- Script com consultas analíticas para o Power BI
-- Adapte conforme seu SGBD (PostgreSQL, MySQL, SQL Server)

-- Consulta 1: Total por categoria
SELECT 
    categoria,
    COUNT(*) as quantidade,
    SUM(valor) as total_valor,
    AVG(valor) as media_valor
FROM dados_coletados
GROUP BY categoria
ORDER BY total_valor DESC;

-- Consulta 2: Dados por período (últimos 30 dias)
SELECT 
    DATE(data_coleta) as data,
    COUNT(*) as registros,
    SUM(valor) as total_dia
FROM dados_coletados
WHERE data_coleta >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY DATE(data_coleta)
ORDER BY data DESC;

-- Consulta 3: Métricas consolidadas
SELECT 
    m.metrica,
    m.valor,
    m.periodo,
    m.data_processamento
FROM metricas_processadas m
ORDER BY m.data_processamento DESC;

-- Consulta 4: Análise por origem
SELECT 
    origem,
    COUNT(*) as total_registros,
    SUM(valor) as valor_total,
    AVG(valor) as valor_medio
FROM dados_coletados
GROUP BY origem;

