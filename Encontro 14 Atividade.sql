USE DB_ProfPedroAugusto;

CREATE TABLE IF NOT EXISTS E14_Produtos(
	ID INT PRIMARY KEY AUTO_INCREMENT,
	Nome VARCHAR(50),
    Preco DECIMAL(10,2),
    Estoque INT
);

INSERT INTO E14_Produtos(Nome, Preco, Estoque)
VALUES('Pão Francês', 0.80, 50),
('Bolo de Fubá', 15.00, 3),
('Sonho de Creme', 6.50, 8),
('Esfiha de Carne', 7.00, 9),
('Coxinha de Frango', 5.00, 15),
('Fatia de Bolo de Chocolate', 4.50, 20),
('Bolo de Chocolate', 30.00, 2),
('Pudim de Pão', 10.00, 4),
('Pão Caseiro', 8.50, 7),
('Bolo de Morango', 35.00, 1);

INSERT INTO E14_Produtos(Nome, Preco, Estoque) VALUES ('Croissant', 7.50, 18);

SELECT * FROM E14_Produtos;

# 01 - Produtos acima de 5 reais
SELECT * FROM E14_Produtos WHERE Preco > 5;

# 02 - Produtos que tem Bolo no nome
SELECT * FROM E14_Produtos WHERE Nome LIKE '%Bolo%';

# 03 - Produtos com estoque abaixo de 20
SELECT * FROM E14_Produtos WHERE Estoque < 20;

# 04 - Produtos entre 3 e 10 reais
SELECT * FROM E14_Produtos WHERE Preco <= 10 AND Preco >= 3;
SELECT * FROM E14_Produtos WHERE Preco BETWEEN 3 AND 10;

# 05 - Produtos que começam com pão
SELECT * FROM E14_Produtos WHERE Nome LIKE 'Pão%';

#06 - Produtos com nome Croissant e estoque maior que 30
SELECT * FROM E14_Produtos WHERE Nome = 'Croissant' AND Estoque > 30;