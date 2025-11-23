-- CONDICIONAIS DENTRO DO T-SQL (CASE E IIF)

CREATE TABLE Clientes(
    Nome VARCHAR(50),
    Saldo DECIMAL(10,2) 
);
GO

INSERT INTO Clientes(Nome, Saldo) VALUES
('Pedro', 4444), ('Peter', 12345), ('Augusto', 9843), ('Pessoa4', 900);
GO

SELECT * FROM Clientes;

SELECT
    Nome,
    Saldo,
    CASE
        WHEN Saldo > 10000 THEN 'PREMIUM'
        WHEN Saldo BETWEEN 5000 AND 10000 THEN 'STANDARD'
        ELSE 'BASIC'
    END AS Categoria FROM Clientes; 

SELECT
    Nome,
    Saldo,
    CASE
        WHEN LEN(Nome) > 5 THEN 'Nome Grande'
        ELSE 'Nome Pequeno'
    END AS 'Tamanho de Nome' FROM Clientes;

SELECT
    Nome,
    Saldo,
    IIF(LEN(Nome) > 5, 'Nome Grande', 'Nome Pequeno') AS TamanhoDeNome
FROM Clientes;

--IIF(Condição, Resultado da condição se verdadeira, Resultado da condição se falso) AS Apelido