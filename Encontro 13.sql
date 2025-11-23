USE DB_ProfPedroAugusto;

CREATE TABLE E13_Vendas(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Produto VARCHAR(100) NOT NULL,
    Quantidade INT NOT NULL,
    Preco_Unitario DECIMAL(10,2) NOT NULL,
    Desconto DECIMAL(10,2) DEFAULT 0.00,
    Data_Venda DATE,
    Categoria VARCHAR(50)
);

INSERT INTO E13_Vendas(Produto, Quantidade, Preco_Unitario, Desconto, Data_Venda, Categoria) VALUES
('iPhone 14', 3, 4999.99, 299.99, '2023-11-15', 'Smartphone'),
('Samsung Galaxy S23', 5, 4299.90, 215.00, '2023-11-18', 'Smartphone'),
('Notebook Dell XPS', 2, 8999.00, 899.90, '2023-11-20', 'Computador'),
('iPad Air', 4, 3799.00, 0.00, '2023-11-22', 'Tablet'),
('Smart TV LG 55"', 3, 3299.99, 230.99, '2023-11-25', 'TV'),
('MacBook Pro', 1, 12999.00, 1299.90, '2023-11-28', 'Computador'),
('Samsung Tablet S7', 6, 2199.90, 329.99, '2023-12-01', 'Tablet'),
('Smartphone Xiaomi', 8, 1899.00, 151.92, '2023-12-03', 'Smartphone');

SELECT * FROM E13_Vendas;

SELECT * FROM E13_Vendas ORDER BY Preco_Unitario ASC; -- ordem crescente 
SELECT * FROM E13_Vendas ORDER BY Preco_Unitario DESC; -- ordem decrescente

SELECT DISTINCT Categoria FROM E13_Vendas; -- retorna apenas um dos resultados iguais, evitando resultados repetidos.

SELECT * FROM E13_Vendas LIMIT 3; -- limita a quantidade de resultados

SELECT * FROM E13_Vendas ORDER BY Quantidade DESC LIMIT 3; -- uso destas restrições em combinação!

SELECT * FROM E13_Vendas WHERE Produto LIKE '%Samsung%';
/*
%a: busca aqueles que terminam com a letra 'a'
a%: busca aqueles que começam com a letra 'a'
%a%: busca aqueles que contém a letra 'a' em qualquer parte do texto
A_C: busca aqueles que iniciam com A e terminam com C (menos utilizado)
*/

SELECT * FROM E13_Vendas WHERE Preco_Unitario > 2500.00 AND Preco_Unitario < 10000.00;
