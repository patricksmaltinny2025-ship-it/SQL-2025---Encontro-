-- GETDATE() retorna a data atual em um campo de tipo DATE
-- CURRENT_TIMESTAMP retorna a data e hora atual

CREATE TABLE Clientes(
    ID INT PRIMARY KEY IDENTITY(1,1),
    Nome VARCHAR(20),
    Saldo DECIMAL(10,2),
    DataCadastro DATE DEFAULT GETDATE()
);

INSERT INTO Clientes(Nome,Saldo) VALUES ('Pedro', 12345.67),
('Augusto',999.99), ('Pessoa',1212.12);
INSERT INTO Clientes(Nome,Saldo) VALUES ('Fulano', 23.5555555);

SELECT * FROM Clientes;

SELECT
    UPPER(Nome) AS 'Nome Maiusculo',
    LOWER(Nome) AS 'Nome Minúsculo',
    LEN(Nome) as 'Tamanho do Nome', --NO WORKBENCH SE CHAMA LENGTH()
    LEFT(Nome, 3) as 'Primeiras Caracteres', --LEFT(Campo, Quantidade de Caracteres) corta a string para a quantidade de caracteres informada a partir da esquerda
    RIGHT(Nome, 3) as 'Ultimos Caracteres',--RIGHT(Campo, Quantidade de Caracteres) corta a string para a quantidade de caracteres informada a partir da direita
    ROUND(Saldo, 0) AS 'Valor Arredondado', --arredonda para a casa mais próxima
    ROUND(Saldo * 0.1 + Saldo, 2) AS 'Valor com Bônus de 10%'
FROM Clientes;
