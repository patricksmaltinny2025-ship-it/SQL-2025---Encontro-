 USE DB_ProfPedroAugusto;
 
CREATE TABLE IF NOT EXISTS E13_Produtos(
	ID INT PRIMARY KEY auto_increment,
    Nome VARCHAR(100) NOT NULL,
    Categoria VARCHAR(50) NOT NULL,
    Preco DECIMAL(10,2) NOT NULL,
    Estoque INT NOT NULL,
    Data_Cadastro TIMESTAMP DEFAULT current_timestamp,
    Marca VARCHAR(50),
    Avaliacao DECIMAL (3,2) default 0.00
);
 
INSERT INTO E13_Produtos(Nome, Categoria, Preco, Estoque, Marca, Avaliacao)
VALUES ('Samsung Galaxy S25', 'Smartphone', 4999.99, 12, 'Samsung', 4.87),
('Notebook Dell Inspiron 7', 'Notebook', 5999.99, 3, 'Dell', 4.23),
('Playstation 5', 'Videogame', 3599.99, 5, 'Sony', 4.97),
('Xbox Series X', 'Videogame', 4299.99, 2, 'Microsoft', 4.45),
('Iphone 17', 'Smartphone', 8999.99, 13, 'Apple', 4.20),
('Tablet Samsung', 'Tablet', 2699.99, 9, 'Samsung', 3.45),
('Macbook Air 13', 'Notebook', 11549.49, 4, 'Apple', 4.99),
('Monitor LG Gamer 144hz', 'Telas', 2499.99, 3, 'LG', 4.67),
('Televisão Samsung 65', 'Telas', 2449.99, 1, 'Samsung', 5.00),
('Ipad Pro', 'Tablet', 6999.99, 10, 'Apple', 3.50);
 
# 01 - Produtos da Apple
SELECT * FROM E13_Produtos WHERE Marca = 'Apple' OR Nome LIKE '%Apple%';
 
# 02 - Produtos com Estoque Crítico
SELECT * FROM E13_Produtos WHERE Estoque < 10;
 
# 03 - Produtos com Preço Premium (acima de 3k)
SELECT * FROM E13_Produtos WHERE Preco > 3000;
 
# 04 - Smartphones bem avaliados
SELECT * FROM E13_Produtos WHERE Categoria = 'Smartphone' AND Avaliacao >= 4.5;
 
# 06 - Produtos com preços entre 1500 e 4000
SELECT * FROM E13_Produtos WHERE Preco >= 1500 AND Preco <= 4000;
SELECT * FROM E13_Produtos WHERE Preco BETWEEN 1500 AND 4000;

# 07 - Produtos da Dell ou Samsung
SELECT * FROM E13_Produtos WHERE Marca = 'Samsung' OR Marca = 'Dell';

# 08 - 3 Produtos mais procurados
SELECT * FROM E13_Produtos ORDER BY Estoque ASC LIMIT 3;
 