USE DB_ProfPedroAugusto;

CREATE TABLE IF NOT EXISTS E15_Fornecedores(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS E15_Produtos(
	ID INT PRIMARY KEY auto_increment,
    Nome VARCHAR(100),
    Preco DECIMAL (10,2),
    Estoque INT,
    FornecedorID INT,
    FOREIGN KEY (FornecedorID) REFERENCES E15_Fornecedores(ID)
);

CREATE TABLE IF NOT EXISTS E15_Vendas(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    ProdutoID INT,
    Quantidade INT,
    DataVenda TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ProdutoID) REFERENCES E15_Produtos(ID)
);

INSERT INTO E15_Fornecedores(Nome) VALUES ('Edilberto'), ('Carlos');

INSERT INTO E15_Produtos(Nome, Preco, Estoque, FornecedorID) VALUES
('Televisão', 2500.00, 3, 1),
('Computador', 5549.99, 2, 2),
('Celular', 3699.99, 15, 1),
('Tablet', 1899.99, 7, 2),
('Teclado', 299.99, 52, 1);

INSERT INTO E15_Vendas(ProdutoID, Quantidade) VALUES
(1, 3),
(2, 6),
(3, 4),
(4, 8),
(5, 6),
(4, 4),
(3, 1),
(2, 2);

SELECT * FROM E15_Fornecedores;
SELECT * FROM E15_Produtos;
SELECT * FROM E15_Vendas;

# 01 - Exibir o nome do produto e seus fornecedores
SELECT P.Nome, F.Nome FROM E15_Produtos AS P INNER JOIN E15_Fornecedores AS F on P.FornecedorID = F.ID;

# 02 - Listar os produtos vendidos com suas quantidades e datas da venda
SELECT P.Nome, V.Quantidade, V.DataVenda FROM E15_Produtos AS P INNER JOIN E15_Vendas AS V ON V.ProdutoID = P.ID;

# 03 - Nome do Produto, Valor total da venda e nome do fornecedor
SELECT P.Nome, V.Quantidade*P.Preco AS ValorTotal, F.Nome FROM E15_Produtos AS P INNER JOIN E15_Vendas AS V on V.ProdutoID = P.ID INNER JOIN E15_Fornecedores AS F ON P.FornecedorID = F.ID;

#04 - Estoque abaixo de 30 e seus fornecedores
SELECT P.Nome, P.Estoque, F.Nome FROM E15_Produtos AS P INNER JOIN E15_Fornecedores AS F ON P.FornecedorID = F.ID WHERE P.Estoque < 30;