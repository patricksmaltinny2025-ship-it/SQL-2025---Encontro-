USE DB_ProfPedroAugusto;

CREATE TABLE IF NOT EXISTS E18_Departamentos(
	ID_depto INT PRIMARY KEY AUTO_INCREMENT,
    Nome_depto VARCHAR(50)
);

CREATE TABLE IF NOT EXISTS E18_NiveisSalariais(
	Nivel VARCHAR(20) PRIMARY KEY,
    SalarioMin DECIMAL(10,2),
    SalarioMax DECIMAL(10,2)
);

CREATE TABLE IF NOT EXISTS E18_Funcionarios(
	ID_func INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(100),
    Salario DECIMAL(10,2),
    ID_depto INT,
    FOREIGN KEY (ID_depto) REFERENCES E18_Departamentos(ID_depto)
);

INSERT INTO E18_Departamentos VALUES (1, 'Vendas'), (2, 'TI'), (3, 'Inovação');
INSERT INTO E18_NiveisSalariais VALUES ('Junior', 3000, 5000), ('Pleno', 5001, 9000), ('Senior', 9001, 15000);
INSERT INTO E18_Funcionarios VALUES (1, 'Ana', 4500, 1), (2, 'Beto', 8200, 1), (3, 'Clara', 12500, 2);

SELECT * FROM E18_Departamentos;
SELECT * FROM E18_NiveisSalariais;
SELECT * FROM E18_Funcionarios;

#01 - Consulte todos os departamentos e quem trabalha neles!
SELECT D.Nome_depto AS 'Departamento', F.Nome AS 'Funcionario' FROM E18_Funcionarios AS F RIGHT JOIN E18_Departamentos AS D
ON F.ID_depto = D.ID_depto;

#02 - Consulte os funcionarios e seu nivel salarial
SELECT F.Nome as 'Funcionarios', F.Salario, N.Nivel as 'Cargo'
FROM E18_Funcionarios AS F JOIN E18_NiveisSalariais AS N
ON F.Salario BETWEEN N.SalarioMin AND N.SalarioMax;

#03 - Consulte os funcionarios nivel Pleno que trabalham no departamento de Vendas
SELECT F.Nome as 'Funcionarios', D.Nome_depto as 'Departamento', N.Nivel as 'Cargo'
FROM E18_Funcionarios AS F JOIN E18_NiveisSalariais AS N
ON F.Salario BETWEEN N.SalarioMin AND N.SalarioMax
JOIN E18_Departamentos AS D ON F.ID_depto = D.ID_depto
WHERE D.Nome_depto = 'Vendas' AND N.Nivel = 'Pleno';