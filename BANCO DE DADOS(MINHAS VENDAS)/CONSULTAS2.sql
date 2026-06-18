SELECT 
	nome,
	preco_compra,
	preco_venda,
	(preco_venda - preco_compra) AS lucro_por_produto
FROM produtos
WHERE status = 'vendido';

SELECT 
	nome,
	preco_compra,
	preco_venda,
	(preco_venda - preco_compra) AS lucro_por_produto
FROM produtos
ORDER BY lucro_por_produto DESC;


SELECT * FROM produtos ORDER BY preco_compra ASC;


SELECT 
	nome,
	preco_compra,
	preco_venda IS NOT NULL,
	(preco_venda - preco_compra) AS lucro_por_produto
FROM produtos
WHERE (preco_venda - preco_compra) > 200;

SELECT SUM(preco_venda) AS faturamento_total
FROM produtos;

SELECT nome, (preco_venda - preco_compra) AS lucro_total FROM produtos
WHERE
status = 'vendido'
AND
preco_venda - preco_compra =(SELECT MAX(preco_venda - preco_compra) FROM produtos);

SELECT nome, (preco_venda - preco_compra) AS lucro_total FROM produtos
WHERE
status = 'vendido'
AND
preco_venda - preco_compra =(SELECT MIN(preco_venda - preco_compra) FROM produtos)





