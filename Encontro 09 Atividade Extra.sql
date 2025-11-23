USE DB_ProfPedroAugusto;

CREATE TABLE IF NOT EXISTS E09_Livros(
	ID INT AUTO_INCREMENT PRIMARY KEY,
    Titulo VARCHAR(50) NOT NULL,
    Autor VARCHAR(30) NOT NULL,
    Ano_Publicacao INT,
    Disponivel BOOLEAN DEFAULT TRUE
);

INSERT INTO E09_Livros(Titulo, Autor, Ano_Publicacao, Disponivel)
VALUES ('A Flecha de Fogo', 'Leonel Caldela', 2018, 0),
('A Deusa no Labirinto', 'Karen Soarele', 2019, 1),
('O Hobbit', 'J.R.R. Tolkien', 1950, 0);

SELECT * FROM E09_Livros;

ALTER TABLE E09_Livros ADD COLUMN Genero VARCHAR(20) DEFAULT 'Fantasia';

UPDATE E09_Livros SET Genero = 'Fantasia Clássica' WHERE ID = 3;

#Consulte todos os livros disponíveis
SELECT * FROM E09_Livros WHERE Disponivel = TRUE;

#Consulte apenas os livros de um determinado autor
SELECT * FROM E09_Livros WHERE Autor = 'Leonel Caldela';