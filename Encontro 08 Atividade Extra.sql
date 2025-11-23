USE DB_ProfPedroAugusto;

CREATE TABLE IF NOT EXISTS E08_Alunos(
	RA INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(50),
    Sobrenome VARCHAR(50),
    Curso VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS E08_Professores(
	Matricula INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100),
    Curso VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS E08_Comentarios(
	ID INT AUTO_INCREMENT PRIMARY KEY,
    Id_Aluno INT,
    Id_Professor INT,
    Comentario TEXT,
    NotaDoProfessor DECIMAL(3,1),
    FOREIGN KEY (Id_Aluno) REFERENCES E08_Alunos(RA),
    FOREIGN KEY (Id_Professor) REFERENCES E08_Professores(Matricula)
);

INSERT INTO E08_Alunos(Nome, Sobrenome, Curso)
VALUES ('Pedro', 'Felisberto', 'Aplicação em Banco de Dados'),
('Augusto','Santos','C# em orientação a objeto');

INSERT INTO E08_Professores(Nome, Curso)
VALUES ('Peter','C# em orientação a objeto');

INSERT INTO E08_Comentarios(Id_Aluno, Id_Professor, Comentario, NotaDoProfessor)
VALUES (2 , 1, 'Muito bom, aula excepcional!', 10.0);

SELECT * FROM E08_Alunos;
SELECT * FROM E08_Professores;
SELECT * FROM E08_Comentarios;

#Consulta 01 - Exibir todos os alunos e seus cursos
SELECT * FROM E08_Alunos;

#Consulta 02 - Listar todos os professores e cursos que lecionam
SELECT * FROM E08_Professores;

#Consulta 03 - Listar comentários com a nota abaixo de 6.0
SELECT * FROM E08_Comentarios WHERE NotaDoProfessor < 6.0;

#Consulta 04 - Listar comentários com a nota acima de 6.0;
SELECT * FROM E08_Comentarios WHERE NotaDoProfessor > 6.0;
