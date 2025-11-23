USE DB_ProfPedroAugusto;

CREATE TABLE E12_Vendas(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Produto VARCHAR(100) NOT NULL,
    Quantidade INT NOT NULL,
    Preco_Unitario DECIMAL(10,2) NOT NULL,
    Desconto DECIMAL(10,2) DEFAULT 0.00,
    Data_Venda DATE,
    Categoria VARCHAR(50)
);

INSERT INTO E12_Vendas(Produto, Quantidade, Preco_Unitario, Desconto, Data_Venda, Categoria) VALUES
('iPhone 14', 3, 4999.99, 299.99, '2023-11-15', 'Smartphone'),
('Samsung Galaxy S23', 5, 4299.90, 215.00, '2023-11-18', 'Smartphone'),
('Notebook Dell XPS', 2, 8999.00, 899.90, '2023-11-20', 'Computador'),
('iPad Air', 4, 3799.00, 0.00, '2023-11-22', 'Tablet'),
('Smart TV LG 55"', 3, 3299.99, 230.99, '2023-11-25', 'TV'),
('MacBook Pro', 1, 12999.00, 1299.90, '2023-11-28', 'Computador'),
('Samsung Tablet S7', 6, 2199.90, 329.99, '2023-12-01', 'Tablet'),
('Smartphone Xiaomi', 8, 1899.00, 151.92, '2023-12-03', 'Smartphone');

SELECT * FROM E12_Vendas;

#01 - Cálculo de Valor Total por Venda
SELECT
	Produto,
    Quantidade,
    Preco_Unitario AS 'Preço Unitário',
    Quantidade * Preco_Unitario AS 'Valor Total'
FROM E12_Vendas;

#02 - Valor com Desconto
SELECT
	Produto,
    Quantidade,
    Preco_Unitario AS 'Preço Unitário',
    Quantidade * Preco_Unitario AS 'Valor Total',
    Desconto,
    (Quantidade * Preco_Unitario) - Desconto AS 'Valor Liquido'
FROM E12_Vendas;

#03 - Arredondamentos
SELECT
	Produto,
    Quantidade,
    ROUND(Preco_Unitario, 0) AS 'Preço Unitário',
    ROUND(Desconto, 1) AS 'Desconto',
	ROUND(Quantidade * Preco_Unitario, 2) AS 'Valor Total'
FROM E12_Vendas;

#04 - Médias e Totais por Categoria
SELECT
	Categoria,
	ROUND(AVG(Preco_Unitario), 2) AS 'Média de Preço',
    SUM(Quantidade) AS 'Soma de Quantidade',
    SUM(Quantidade * Preco_Unitario) AS 'Valor Total'
FROM E12_Vendas GROUP BY Categoria;

#05 - Percentual de Desconto
SELECT
	Produto,
	Desconto,
    ROUND((Desconto / (Quantidade * Preco_Unitario)) * 100, 2) AS Porcentagem
FROM E12_Vendas;

#06 Valor Absoluto e Potência
SELECT
	ABS(
		(SELECT AVG(Preco_Unitario) FROM E12_Vendas WHERE Categoria = 'Smartphone') -
        (SELECT AVG(Preco_Unitario) FROM E12_Vendas)
    ) AS 'Diferença Absoluta'
FROM E12_Vendas;