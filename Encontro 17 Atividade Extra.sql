USE DB_ProfPedroAugusto;

CREATE TABLE E17_Editoras(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(100) NOT NULL,
    Pais VARCHAR(50) NOT NULL,
    Fundacao INT NOT NULL
);

CREATE TABLE E17_Livros(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    Titulo VARCHAR(100) NOT NULL,
    Autor VARCHAR(100) NOT NULL,
    Ano_Publicacao INT NOT NULL,
    Genero VARCHAR(50) NOT NULL,
    ID_Editora INT NOT NULL,
    Foreign Key (ID_Editora) REFERENCES E17_Editoras(ID)
);

CREATE TABLE E17_Emprestimos(
	ID INT PRIMARY KEY AUTO_INCREMENT,
    ID_Livro INT NOT NULL,
    Data_Emprestimo DATE NOT NULL,
    Data_Devolucao DATE NULL,
    Status VARCHAR(20) DEFAULT 'Ativo'
);

INSERT INTO E17_Editoras(nome, pais, fundacao) VALUES
('Editora Brasil', 'Brasil', 1980),
('Global Editora', 'Brasil', 1995),
('Companhia das Letras', 'Brasil', 1986),
('Penguin Random House', 'EUA', 2013),
('HarperCollins', 'EUA', 1817),
('Jambô Editora', 'Brasil', 2002);

INSERT INTO E17_Livros(titulo, autor, ano_publicacao, genero, id_editora) VALUES
('Dom Casmurro', 'Machado de Assis', 1899, 'Romance', 1),
('A Flecha de Fogo', 'Leonel Caldela', 2018, 'Fantasia', 6),
('1984', 'George Orwell', 1949, 'Ficção', 4),
('A Deusa no Labirinto', 'Karen Soarelle', 2019, 'Fantasia', 6),
('Harry Potter e a Pedra Filosofal', 'J.K. Rowling', 1997, 'Fantasia', 5),
('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 1943, 'Infantil', 3),
('Grande Sertão: Veredas', 'Guimarães Rosa', 1956, 'Romance', 2);

INSERT INTO E17_Emprestimos(id_livro, data_emprestimo, data_devolucao, Status) VALUES
(1, '2024-01-15', '2024-01-30', 'Devolvido'),
(3, '2024-02-10', NULL, 'Ativo'),
(5, '2024-02-15', '2024-03-01', 'Devolvido'),
(1, '2024-02-20', NULL, 'Ativo'),
(6, '2024-03-05', NULL, 'Ativo'),
(4, '2024-01-20', '2024-02-05', 'Devolvido');

SELECT * FROM E17_Editoras;
SELECT * FROM E17_Livros;
SELECT * FROM E17_Emprestimos;

# 01 - Livros e suas editoras
SELECT L.Titulo, E.Nome FROM E17_Livros AS L INNER JOIN E17_Editoras AS E
ON L.ID_Editora = E.ID;

# 02 - Editoras sem livros
SELECT E.Nome FROM E17_Livros AS L RIGHT JOIN E17_Editoras AS E
ON L.ID_Editora = E.ID WHERE L.ID is NULL;

# 03 - Livros nunca emprestados
SELECT L.ID, L.Titulo, EM.Status FROM E17_Livros AS L LEFT JOIN E17_Emprestimos AS EM
ON EM.ID_Livro = L.ID WHERE EM.ID_Livro IS NULL;

# 04 - Empréstimos + Detalhes do livro
SELECT L.Titulo, L.Autor, L.Ano_Publicacao, L.Genero, EM.Status
FROM E17_Emprestimos AS EM INNER JOIN E17_Livros AS L
ON EM.ID_Livro = L.ID;

SELECT L.Titulo, L.Autor, L.Ano_Publicacao, L.Genero, E.Nome, EM.Status
FROM E17_Emprestimos AS EM INNER JOIN E17_Livros AS L
ON EM.ID_Livro = L.ID INNER JOIN E17_Editoras AS E ON L.ID_Editora = E.ID;

# 05 - Livros mais populares
SELECT L.Titulo, L.Autor, COUNT(EM.ID) as Total_Emprestimos
FROM E17_Livros AS L LEFT JOIN E17_Emprestimos AS EM
ON L.ID = EM.ID_Livro GROUP BY L.Titulo, L.Autor ORDER BY Total_Emprestimos DESC;

# 06 - Emprestimos ativos + detalhes do livro e editora
SELECT L.Titulo, L.Autor, L.Ano_Publicacao, L.Genero, E.Nome, E.Pais, E.Fundacao, EM.Status
FROM E17_Emprestimos AS EM INNER JOIN E17_Livros AS L
ON EM.ID_Livro = L.ID INNER JOIN E17_Editoras AS E ON L.ID_Editora = E.ID WHERE EM.Status = 'Ativo';

#07 - Editoras com quantidade de livros
SELECT E.Nome, COUNT(L.ID) AS Total_Livros FROM E17_Editoras as E LEFT JOIN E17_Livros as L
ON E.ID = L.ID_Editora GROUP BY E.Nome ORDER BY Total_Livros DESC;