USE DB_ProfPedroAugusto;

CREATE TABLE IF NOT EXISTS E17_Produtos(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(50),
    Preco DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS E17_Vendas(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Quantidade INT,
    ProdutoID INT,
    FOREIGN KEY (ProdutoID) REFERENCES E17_Produtos(ID)
);

CREATE TABLE IF NOT EXISTS E17_FaixaPreco(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Faixa_Min DECIMAL(10,2),
    Faixa_Max DECIMAL(10,2),
    Categoria VARCHAR(20)
);

INSERT INTO E17_Produtos(Nome, Preco) VALUES
('Pão Francês', 0.85), ('Bolo de Brigadeiro', 35.00), ('Pudim de Quilo', 60.00);

INSERT INTO E17_Vendas(Quantidade, ProdutoID) VALUES
(34,1), (23,1), (2,3), (12,1), (1,3);

INSERT INTO E17_FaixaPreco(Faixa_Min, Faixa_Max, Categoria) VALUES
(0.00, 4.99, 'Barato'), (5.00, 39.99, 'Intermediário'), (40.00, 99.99, 'Caro');

# 01 - Fazer OUTER JOIN para mostrar todos os produtos e suas vendas 
SELECT P.Nome, P.Preco, V.Quantidade FROM E17_Produtos AS P LEFT JOIN E17_Vendas as V
ON V.ProdutoID = P.ID;
SELECT P.Nome, P.Preco, COUNT(V.ID) as Vendas FROM E17_Produtos AS P LEFT JOIN E17_Vendas as V
ON V.ProdutoID = P.ID GROUP BY P.ID;


#02 - Fazer JOIN não idêntico para categorizar os produtos
SELECT P.Nome, P.Preco, F.Categoria FROM E17_Produtos AS P INNER JOIN E17_FaixaPreco AS F
ON P.Preco BETWEEN F.Faixa_Min AND F.Faixa_Max;