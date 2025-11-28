-- ==========================================================
-- ATUALIZAÇÃO E DELETE DE DADOS
-- ==========================================================

-- --- COMANDOS DE UPDATE (3 exemplos) ---

-- 1. Atualizar o estoque do Mouse Logitech (id 3) após a chegada de um novo lote
UPDATE PRODUTO
SET estoque_quantidade = estoque_quantidade + 50
WHERE id_produto = 3;

-- 2. Aplicar um desconto de 10% em todos os monitores (Categoria 3)
UPDATE PRODUTO
SET preco_atual = preco_atual * 0.90
WHERE id_categoria = 3;

-- 3. Atualizar o status do pedido da Carla (id 3) para 'Pago'
UPDATE PEDIDO
SET status = 'Pago'
WHERE id_pedido = 3;


-- --- COMANDOS DE DELETE (3 exemplos) ---

-- 1. O cliente Bruno cadastrou um endereço errado (Av. Atlântica) e quer removê-lo.
-- O id_endereco dele era 2.
DELETE FROM ENDERECO
WHERE id_endereco = 2;

-- 2. A loja decidiu parar de vender o 'Teclado Mecânico RGB' (id 4).
-- Nota: Se este produto já foi vendido, isso pode gerar erro de chave estrangeira.
-- Neste cenário didático, vamos supor que estamos apagando um produto cadastrado errado que nunca foi vendido.
-- Vamos deletar um produto hipotético que acabamos de criar por engano:
INSERT INTO PRODUTO (id_produto, nome, sku, preco_atual, estoque_quantidade, id_categoria) 
VALUES (99, 'Produto Errado', 'ERR-001', 10.00, 0, 2);

DELETE FROM PRODUTO
WHERE id_produto = 99;

-- 3. Cancelar o Pedido nº 3 (Carla).
-- Como há integridade referencial, primeiro removemos os itens do pedido, depois o cabeçalho.
DELETE FROM ITEM_PEDIDO WHERE id_pedido = 3;
DELETE FROM PEDIDO WHERE id_pedido = 3;