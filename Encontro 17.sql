USE DB_ProfPedroAugusto;

CREATE TABLE IF NOT EXISTS E17_Clientes(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(20),
    Score_Credito INT
);

CREATE TABLE IF NOT EXISTS E17_Faixas(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Score_Min INT,
    Score_Max INT,
    Risco VARCHAR(10)
);

INSERT INTO E17_Clientes(Nome, Score_Credito) VALUES
('Pedro', 699), ('Augusto', 998), ('Peter', 323);

INSERT INTO E17_Faixas(Score_Min, Score_Max, Risco) VALUES
( 0, 499, 'Baixo'), (500, 699, 'Médio'), (700, 999, 'Alto');

SELECT c.Nome, c.Score_Credito, f.Risco
FROM E17_Clientes AS c JOIN E17_Faixas AS f
ON c.Score_Credito BETWEEN f.Score_Min AND f.Score_Max; 
