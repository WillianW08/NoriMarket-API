-- Inserir dados de teste para Produtos
INSERT INTO produtos (nome, preco, estoque) VALUES ('NoriMarket de Carne', 5.50, true);
INSERT INTO produtos (nome, preco, estoque) VALUES ('NoriMarket de Vegetais', 4.50, true);
INSERT INTO produtos (nome, preco, estoque) VALUES ('NoriMarket de Camarão', 6.50, true);
-- Inserir dados de teste para Clientes
INSERT INTO clientes (nome, cliente_desde) VALUES ('WillianWeslei5133272', '2024-01-15');
INSERT INTO clientes (nome, cliente_desde) VALUES ('Maria Santos', '2024-02-20');
INSERT INTO clientes (nome, cliente_desde) VALUES ('Pedro Oliveira', '2024-03-10');
-- Inserir dados de teste para Pedidos
INSERT INTO pedidos (cliente_id, produto_id, quantidade) VALUES (1, 1, 5);
INSERT INTO pedidos (cliente_id, produto_id, quantidade) VALUES (2, 2, 3);
INSERT INTO pedidos (cliente_id, produto_id, quantidade) VALUES (3, 3, 2);