USE DB_ProfPedroAugusto;

CREATE TABLE E11_Clientes(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(100) NOT NULL,
    Saldo DECIMAL(10,2) DEFAULT 0.00
);

CREATE TABLE E11_Transacoes(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Tipo VARCHAR(100),
    Valor DECIMAL(10,2),
    Data_Transacao TIMESTAMP DEFAULT current_timestamp
);

INSERT INTO E11_Clientes(Nome, Saldo) VALUES
('João Silva', 1000.00),
('Maria Santos', 500.00);

START TRANSACTION; -- pode ser BEGIN também, é a mesma coisa
UPDATE E11_Clientes SET Saldo = 800.00 WHERE ID = 1;
UPDATE E11_Clientes SET Saldo = 700.00 WHERE ID = 2;
INSERT INTO E11_Transacoes(Tipo, Valor) VALUES ('Pix',200.00);
ROLLBACK;

SELECT * FROM E11_Clientes;
SELECT * FROM E11_Transacoes;

START TRANSACTION;
UPDATE E11_Clientes SET Saldo = 980.00 WHERE ID = 1;
UPDATE E11_Clientes SET Saldo = 520.00 WHERE ID = 2;
INSERT INTO E11_Transacoes(Tipo, Valor) VALUES ('Pix',20.00);
COMMIT;