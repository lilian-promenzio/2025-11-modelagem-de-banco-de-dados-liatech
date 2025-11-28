-- ==========================================================
-- CONSULTAS (SELECT)
-- ==========================================================

-- 1. Listar todos os produtos da categoria 'Hardware' com preço acima de R$ 1000
SELECT p.nome, p.sku, p.preco_atual
FROM PRODUTO p
JOIN CATEGORIA c ON p.id_categoria = c.id_categoria
WHERE c.nome_categoria = 'Hardware' AND p.preco_atual > 1000.00;

-- 2. Relatório de Pedidos: Nome do Cliente, Status do Pedido e Valor Total, ordenado pelos mais recentes
SELECT c.nome AS Nome_Cliente, p.id_pedido, p.status, p.valor_total, p.data_pedido
FROM PEDIDO p
JOIN CLIENTE c ON p.id_cliente = c.id_cliente
ORDER BY p.data_pedido DESC;

-- 3. Consultar quais produtos compõem o Pedido nº 1
SELECT pr.nome, i.quantidade, i.preco_unitario_historico
FROM ITEM_PEDIDO i
JOIN PRODUTO pr ON i.id_produto = pr.id_produto
WHERE i.id_pedido = 1;

-- 4. Listar os Top 3 produtos mais caros da loja (LIMIT)
SELECT nome, preco_atual
FROM PRODUTO
ORDER BY preco_atual DESC
LIMIT 3;