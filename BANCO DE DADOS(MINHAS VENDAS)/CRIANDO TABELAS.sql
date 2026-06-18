USE minhas_vendas;

CREATE TABLE clientes(
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(200) NOT NULL,
telefone VARCHAR(100));


CREATE TABLE produtos(
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(200) NOT NULL,
descricao TEXT, 

data_compra DATE DEFAULT (CURRENT_DATE),
preco_compra INT NOT NULL,

status ENUM('estoque', 'vendido') DEFAULT 'estoque',

data_venda DATE, 
preco_venda INT, 

cliente_id INT, 
FOREIGN KEY (cliente_id) REFERENCES clientes(id));

