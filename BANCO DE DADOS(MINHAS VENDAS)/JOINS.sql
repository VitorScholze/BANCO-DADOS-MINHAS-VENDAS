-- Consultador comprador de cada produto
SELECT
	p.nome AS produto,
    c.nome AS cliente
FROM produtos p 
JOIN clientes c ON p.cliente_id = c.id
WHERE status = 'vendido';


-- Relatorio complete de vendas
SELECT 
	p.nome as produto,
    c.nome as cliente,
    p.data_venda,
    p.preco_compra,
    p.preco_venda,
    p.preco_venda - p.preco_compra AS lucro_venda
FROM produtos p 
JOIN clientes c 
ON p.cliente_id = c.id
ORDER BY data_venda DESC;

-- Mostrar vendas feitas no dia do maior preco de venda ao menor
SELECT 
	p.nome AS produto,
    c.nome AS cliente,
    p.preco_venda
FROM produtos p
JOIN clientes c ON p.cliente_id = c.id
WHERE data_venda = CURRENT_DATE
ORDER BY preco_venda DESC;



    


