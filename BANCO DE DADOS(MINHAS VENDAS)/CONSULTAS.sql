-- Cadastra um novo cliente no banco de dados
INSERT INTO clientes (nome, telefone)
VALUES ('Anonimo7', 'xx-xxxxx xxxxx');


-- Lista todos os produtos cadastrados
SELECT * FROM produtos;


-- Lista todos os clientes cadastrados
SELECT * FROM clientes;


-- Registra a venda de um produto
-- Atualiza o status, a data da venda, o preço de venda e o comprador
UPDATE produtos
SET
    status = 'vendido',
    data_venda = CURRENT_DATE,
    preco_venda = 1350,
    cliente_id = 2
WHERE id = 8;


-- Calcula o lucro total de todos os produtos vendidos
SELECT
    SUM(preco_venda - preco_compra) AS lucro_total
FROM produtos
WHERE status = 'vendido';


-- Calcula o lucro total das vendas realizadas hoje
SELECT
    SUM(preco_venda - preco_compra) AS lucro_total_dia
FROM produtos
WHERE data_venda = CURRENT_DATE;


-- Lista os produtos com preço de compra maior que R$ 500
SELECT
    nome,
    preco_compra,
    descricao
FROM produtos
WHERE preco_compra > 500;


-- Lista os produtos vendidos por mais de R$ 1.000
SELECT *
FROM produtos
WHERE preco_venda > 1000;


-- Lista os produtos comprados hoje
SELECT *
FROM produtos
WHERE data_compra = CURRENT_DATE;


-- Lista os produtos que estão em estoque
SELECT *
FROM produtos
WHERE status = 'estoque';


-- Lista os produtos que possuem descrição preenchida
SELECT *
FROM produtos
WHERE descricao IS NOT NULL;







    

