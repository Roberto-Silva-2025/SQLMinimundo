CREATE TABLE Categoria (
id_categoria INTEGER PRIMARY KEY NOT NULL,
descricao VARCHAR(100) NOT NULL
);
CREATE TABLE Produto (
id_produto INTEGER PRIMARY KEY NOT NULL,
nome VARCHAR(150) NOT NULL,
categoria VARCHAR(50) NOT NULL,
preco_unitario DECIMAL(10, 2) NOT NULL,
codigo_barras VARCHAR(50) NOT NULL
);
CREATE TABLE Fornecedor (
id_fornecedor INTEGER PRIMARY KEY NOT NULL,
nome VARCHAR(150) NOT NULL,
telefone VARCHAR(20),
email VARCHAR(100)
);
CREATE TABLE Produto_Fornecedor (
id_produto INTEGER NOT NULL,
id_fornecedor INTEGER NOT NULL,
PRIMARY KEY (id_produto, id_fornecedor),
FOREIGN KEY (id_produto) REFERENCES Produto(id_produto),
FOREIGN KEY (id_fornecedor) REFERENCES
Fornecedor(id_fornecedor)
);
CREATE TABLE Lote (
id_lote INTEGER PRIMARY KEY NOT NULL,
id_produto INTEGER NOT NULL,
quantidade INTEGER NOT NULL,
data_fabricacao DATE NOT NULL,
data_validade DATE NOT NULL,
FOREIGN KEY (id_produto) REFERENCES Produto(id_produto));
CREATE TABLE Entrada_Mercadoria (
id_entrada INTEGER PRIMARY KEY NOT NULL,
id_lote INTEGER NOT NULL,
quantidade INTEGER NOT NULL,
data_entrada DATE NOT NULL,
FOREIGN KEY (id_lote) REFERENCES Lote(id_lote)
);
CREATE TABLE Saida (
id_saida INTEGER PRIMARY KEY NOT NULL,
id_produto INTEGER NOT NULL,
quantidade INTEGER NOT NULL,
tipo_saida VARCHAR(20) NOT NULL,
data_saida DATE NOT NULL,
FOREIGN KEY (id_produto) REFERENCES Produto(id_produto)
);
INSERT INTO Categoria (id_categoria, descricao) VALUES
(1, 'Bebidas'),
(2, 'Alimentos'),
(3, 'Higiene');
INSERT INTO Produto (id_produto, nome, categoria,
preco_unitario, codigo_barras) VALUES
(1, 'Refrigerante Cola 2L', 'Bebidas', 7.99, '7891234567890'),
(2, 'Café Torrado 500g', 'Alimentos', 12.50, '7899876543210'),
(3, 'Sabonete Barra', 'Higiene', 2.99, '7894561239870');
INSERT INTO Fornecedor (id_fornecedor, nome, telefone, email)
VALUES
(1, 'Distribuidora A', '1122334455',
'contato@distribuidoraa.com'),(2, 'Distribuidora B', '2233445566',
'contato@distribuidorab.com');
INSERT INTO Produto_Fornecedor (id_produto, id_fornecedor)
VALUES
(1, 1),
(2, 1),
(3, 2);
INSERT INTO Lote (id_lote, id_produto, quantidade,
data_fabricacao, data_validade) VALUES
(1, 1, 100, '2025-10-01', '2026-04-01'),
(2, 2, 50, '2025-11-05', '2026-05-05'),
(3, 3, 200, '2025-09-15', '2026-09-15');
INSERT INTO Entrada_Mercadoria (id_entrada, id_lote,
quantidade, data_entrada) VALUES
(1, 1, 100, '2025-10-03'),
(2, 2, 50, '2025-11-07'),
(3, 3, 200, '2025-09-20');
INSERT INTO Saida (id_saida, id_produto, quantidade,
tipo_saida, data_saida) VALUES
(1, 1, 10, 'venda', '2025-11-01'),
(2, 2, 5, 'venda', '2025-11-02'),
(3, 3, 15, 'descarte', '2025-11-10');
-- Consulta 1: Produtos com seus fornecedores
SELECT p.id_produto, p.nome AS produto_nome, f.nome AS
fornecedor_nome
FROM Produto p
JOIN Produto_Fornecedor pf ON p.id_produto = pf.id_produto
JOIN Fornecedor f ON pf.id_fornecedor = f.id_fornecedor
ORDER BY p.nome
LIMIT 5;-- Consulta 2: Estoque atual por produto
SELECT p.nome, SUM(l.quantidade) AS estoque_total
FROM Produto p
JOIN Lote l ON p.id_produto = l.id_produto
GROUP BY p.id_produto, p.nome
ORDER BY estoque_total DESC;
-- Comandos UPDATE
UPDATE Produto SET preco_unitario = 13.50 WHERE nome = 'Café
Torrado 500g';
UPDATE Lote SET quantidade = 90 WHERE id_lote = 1;
UPDATE Fornecedor SET telefone = '3344556677' WHERE nome =
'Distribuidora B';
-- Comandos DELETE
DELETE FROM Entrada_Mercadoria WHERE id_entrada = 3;
DELETE FROM Saida WHERE tipo_saida = 'descarte' AND data_saida
> '2025-11-05';
DELETE FROM Produto_Fornecedor WHERE id_produto = (SELECT
id_produto FROM Produto WHERE nome = 'Sabonete Barra');
DELETE FROM Produto WHERE nome = 'Sabonete Barra';