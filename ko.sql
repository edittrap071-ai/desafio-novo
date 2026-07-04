-- 1. Seleção simples
SELECT * FROM peca;

-- 2. Filtro com WHERE (Veículos de um cliente específico)
SELECT * FROM veiculo WHERE id_cliente = 1;

-- 3. Atributo derivado (Custo total do serviço = mão de obra + valor das peças - aqui simplificado)
SELECT descricao, (mao_de_obra * 1.10) AS preco_com_imposto FROM servico;

-- 4. Ordenação (Peças mais caras primeiro)
SELECT * FROM peca ORDER BY preco DESC;

-- 5. Junções complexas e Filtro de grupos (HAVING)
-- Quais veículos tiveram mais de 2 serviços registrados?
SELECT v.modelo, COUNT(s.id_servico) AS total_servicos
FROM veiculo v
JOIN servico s ON v.id_veiculo = s.id_veiculo
GROUP BY v.id_veiculo
HAVING COUNT(s.id_servico) > 2;