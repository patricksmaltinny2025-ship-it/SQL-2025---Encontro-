USE DB_ProfPedroAugusto;

CREATE TABLE IF NOT EXISTS E12_Produtos(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(50),
    Preco DECIMAL (10,2)
);

INSERT INTO E12_Produtos (Nome,Preco)
VALUES ('Bolo de Laranja',10.50),
('Pão Francês',0.50),
('Croissant',2.50),
('Bolo de Chocolate',12.50);

INSERT INTO E12_Produtos(Nome,Preco) VALUES ('Sonho de Creme', 6.49);

SELECT * FROM E12_Produtos;

#Funções de texto
SELECT
	Nome,
	LENGTH(Nome) AS Comprimento, -- retorna o comprimento do campo
    UPPER(Nome) AS Maiusculo,
    LOWER(Nome) AS Minusculo
FROM E12_Produtos;

#Funções numéricas
SELECT
	Preco,
    ROUND(Preco, 0) AS 'Preco Arredondado', -- arredonda para o número mais próximo
    ABS(Preco) AS 'Numero Absoluto', -- Valor sempre positivo (absoluto)
    CEILING(Preco), -- arredonda pra cima sempre
    FLOOR(Preco), -- arredonda pra baixo sempre
    Preco / 2 AS 'Desconto 50%', -- exemplo de cálculo em uma coluna (divisão)
    ROUND(Preco * 0.9, 2) AS 'Desconto 10%' -- aplica 10% de desconto no valor de preço e arredonda o valor final para sobrar apenas 2 casas após a virgula
FROM E12_Produtos;

#Funções de agregação
SELECT
	COUNT(*) AS 'Quantidade de Registros', -- Retorna a quantidade de registros dessa coluna
    AVG(Preco) AS 'Média de preço', -- Retorna a média aritmética da coluna
    Nome
FROM E12_Produtos GROUP BY Nome; -- Group By para agrupar resultados em uma coluna específica. É obrigatório em leituras que utilizam funções de agregação aliadas a colunas comuns