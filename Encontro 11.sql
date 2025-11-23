USE DB_ProfPedroAugusto;

CREATE TABLE IF NOT EXISTS E11_Alunos(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(100) NOT NULL,
    Sobrenome VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE,
    DataNascimento DATE,
    Ativo BOOLEAN DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS E11_Cursos(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Titulo VARCHAR(200) NOT NULL,
    Descricao TEXT,
    CargaHoraria INT,
    Preci DECIMAL(10, 2)
);

INSERT INTO E11_Alunos (Nome, Sobrenome, Email, DataNascimento)
VALUES ('Ana', 'Costa', 'ana.costa@email.com', '2000-01-10');

INSERT INTO E11_Alunos (Nome, Sobrenome, Email, DataNascimento, Ativo)
VALUES ('Pedro' , 'Lima', 'pedro.lima@email.com', '1998-03-22', FALSE) ; -- Pedro sera inativo

INSERT INTO E11_Alunos (Nome, Sobrenome, Email) -- DataNascimento sera nula
VALUES ('Mariana', 'Souza', 'mariana.s@email.com');

INSERT INTO E11_Alunos (Nome, Sobrenome, Email, DataNascimento)
VALUES ('Carlos', 'Gomes', 'carlos.g@email.com', '2001-11-05');

INSERT INTO E11_Cursos (Titulo, Descricao, CargaHoraria, Preci)
VALUES ('Introdução ao SQL', 'Curso básico de SQL para iniciantes.', 40, 299.90);

INSERT INTO E11_Cursos (Titulo, Descricao, CargaHoraria, Preci)
VALUES ('Desenvolvimento Web com Python', 'Aprenda a criar aplicações web com Python e Django.', 80, 599.90);

INSERT INTO E11_Cursos (Titulo, Descricao, CargaHoraria, Preci)
VALUES ('Banco de Dados Avançado', 'Tópicos avançados em otimização e modelagem.', 60, 450.00);

SELECT * FROM E11_Alunos;
SELECT * FROM E11_Cursos;

#update simples de transação implícita (o commit é executado junto do comando de maneira implícita)
UPDATE E11_Alunos SET Email = 'pedro.novo.email@email.com' WHERE ID = 2;

BEGIN; -- ou START TRANSACTION, vai de você!
UPDATE E11_Alunos SET Ativo = 0 WHERE ID = 3;
ROLLBACK;

BEGIN;
UPDATE E11_Cursos SET
CargaHoraria = 45,
Preci = 430.00
WHERE ID = 1;
COMMIT; #Se eu fecho o MYSQL de vez sem dar o commit, ele provavelmente irá desfazer a transação.

BEGIN;
DELETE FROM E11_Alunos WHERE ID = 2;
ROLLBACK;