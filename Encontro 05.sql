-- Substitua o nome das tabelas e do banco de dados pelo seu nome correspondente --

CREATE DATABASE IF NOT EXISTS DB_ProfPedroAugusto;
USE DB_ProfPedroAugusto;

CREATE TABLE IF NOT EXISTS E05_Cliente(
	Id INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100),
    Telefone VARCHAR(20),
    Email VARCHAR(100)
);

SELECT * FROM E05_Cliente;

INSERT INTO E05_Cliente(Nome, Telefone, Email)
VALUES ('Pedro Augusto','(00)91234-5678','pedro@gmail.com');