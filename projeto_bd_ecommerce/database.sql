
CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    data_cadastro DATE NOT NULL
);

CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

CREATE TABLE pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido DATE NOT NULL,
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente)
);

CREATE TABLE item_pedido (
    id_item INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT,
    id_produto INT,
    quantidade INT NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido),
    FOREIGN KEY (id_produto) REFERENCES produto(id_produto)
);

-- Dados de teste
INSERT INTO cliente (nome, email, data_cadastro) VALUES
('Ana Silva', 'ana@email.com', '2024-01-10'),
('Carlos Souza', 'carlos@email.com', '2024-02-05');

INSERT INTO categoria (nome) VALUES
('Eletrônicos'),
('Roupas');

INSERT INTO produto (nome, preco, id_categoria) VALUES
('Notebook', 3500.00, 1),
('Camiseta', 79.90, 2);

INSERT INTO pedido (data_pedido, id_cliente) VALUES
('2024-03-01', 1),
('2024-03-02', 2);

INSERT INTO item_pedido (id_pedido, id_produto, quantidade) VALUES
(1, 1, 1),
(2, 2, 2);

-- Consulta de validação
SELECT c.nome AS cliente, p.id_pedido, pr.nome AS produto, ip.quantidade
FROM cliente c
JOIN pedido p ON c.id_cliente = p.id_cliente
JOIN item_pedido ip ON p.id_pedido = ip.id_pedido
JOIN produto pr ON ip.id_produto = pr.id_produto;
