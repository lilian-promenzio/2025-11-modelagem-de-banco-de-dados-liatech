-- ==========================================================
-- POVOAMENTO - LIATECH
-- ==========================================================

-- 1. Inserindo Categorias
INSERT INTO CATEGORIA (id_categoria, nome_categoria, descricao) VALUES
(1, 'Hardware', 'Peças internas para computadores como processadores e placas de vídeo'),
(2, 'Periféricos', 'Equipamentos externos como mouses, teclados e headsets'),
(3, 'Monitores', 'Telas e displays de alta resolução');

-- 2. Inserindo Produtos
-- Preços fictícios para exemplo
INSERT INTO PRODUTO (id_produto, nome, sku, preco_atual, estoque_quantidade, descricao_detalhada, id_categoria) VALUES
(1, 'Processador Intel Core i5', 'INT-I5-12400', 1200.00, 50, 'Processador de 12ª geração, 6 núcleos', 1),
(2, 'Placa de Vídeo RTX 3060', 'NV-RTX3060-12G', 2500.00, 20, 'Placa gráfica com 12GB GDDR6', 1),
(3, 'Mouse Gamer Logitech', 'LOG-G502', 250.00, 100, 'Mouse com 16000 DPI e botões programáveis', 2),
(4, 'Teclado Mecânico RGB', 'RED-K552', 180.00, 80, 'Teclado switch blue compacto', 2),
(5, 'Monitor 24pol IPS', 'LG-24MK600', 800.00, 30, 'Monitor Full HD 75Hz', 3);

-- 3. Inserindo Clientes
INSERT INTO CLIENTE (id_cliente, nome, cpf, email, senha, telefone) VALUES
(1, 'Ana Clara Souza', '123.456.789-00', 'ana.souza@email.com', 'hashsenha123', '(11) 99999-1111'),
(2, 'Bruno Mendes', '987.654.321-99', 'bruno.mendes@email.com', 'hashsenha456', '(21) 98888-2222'),
(3, 'Carla Dias', '456.789.123-44', 'carla.dias@email.com', 'hashsenha789', '(31) 97777-3333');

-- 4. Inserindo Endereços
INSERT INTO ENDERECO (id_endereco, logradouro, numero, complemento, bairro, cep, cidade, uf, id_cliente) VALUES
(1, 'Rua das Flores', '100', 'Apto 202', 'Jardins', '01001-000', 'São Paulo', 'SP', 1),
(2, 'Av. Atlântica', '1500', NULL, 'Copacabana', '22000-000', 'Rio de Janeiro', 'RJ', 2),
(3, 'Rua da Serra', '50', 'Casa', 'Centro', '30000-000', 'Belo Horizonte', 'MG', 3);

-- 5. Inserindo Pedidos
-- Pedido 1: Ana comprou um Mouse e um Teclado
INSERT INTO PEDIDO (id_pedido, data_pedido, valor_total, status, valor_frete, id_cliente) VALUES
(1, '2023-10-01 10:30:00', 450.00, 'Entregue', 20.00, 1);

-- Pedido 2: Bruno comprou uma RTX 3060
INSERT INTO PEDIDO (id_pedido, data_pedido, valor_total, status, valor_frete, id_cliente) VALUES
(2, '2023-10-05 15:45:00', 2550.00, 'Enviado', 50.00, 2);

-- Pedido 3: Carla fez um pedido mas ainda não pagou
INSERT INTO PEDIDO (id_pedido, data_pedido, valor_total, status, valor_frete, id_cliente) VALUES
(3, '2023-10-10 09:00:00', 1200.00, 'Aguardando Pagamento', 0.00, 3);

-- 6. Inserindo Itens dos Pedidos (Tabela Associativa)
-- Itens do Pedido 1 (Ana)
INSERT INTO ITEM_PEDIDO (id_pedido, id_produto, quantidade, preco_unitario_historico) VALUES
(1, 3, 1, 250.00), -- 1 Mouse
(1, 4, 1, 180.00); -- 1 Teclado

-- Itens do Pedido 2 (Bruno)
INSERT INTO ITEM_PEDIDO (id_pedido, id_produto, quantidade, preco_unitario_historico) VALUES
(2, 2, 1, 2500.00); -- 1 Placa de Vídeo

-- Itens do Pedido 3 (Carla)
INSERT INTO ITEM_PEDIDO (id_pedido, id_produto, quantidade, preco_unitario_historico) VALUES
(3, 1, 1, 1200.00); -- 1 Processador