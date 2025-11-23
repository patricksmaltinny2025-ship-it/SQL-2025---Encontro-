CREATE TABLE funcionarios(
    id INT PRIMARY KEY IDENTITY(1,1),
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50) NOT NULL,
    salario DECIMAL(10,2) NOT NULL,
    departamento VARCHAR(50) NOT NULL,
    data_admissao DATE NOT NULL,
    data_nascimento DATE NOT NULL,
    nivel_experiencia INT NOT NULL,
    projetos_concluidos INT DEFAULT 0,
    ultima_avaliacao DECIMAL(3,2) DEFAULT 0.00,
    ativo BIT DEFAULT 1
);

INSERT INTO
Funcionarios(nome,cargo,salario,departamento,data_admissao,data_nascimento, nivel_experiencia,projetos_concluidos,ultima_avaliacao,ativo)
VALUES
('Tarita', 'Desenvolvedora', 5000.40, 'TI', '2025-02-20', '1997-10-19', 1, 4, 4.50, 1),
('Carlos', 'Analista', 4500.00, 'TI', '2024-05-10', '1995-07-12', 2, 6, 4.25, 1),
('Mariana', 'Gerente', 9000.00, 'TI', '2023-03-15', '1990-01-25', 3, 10, 4.75, 1),
('Ana', 'Desenvolvedora', 4800.50, 'TI', '2025-01-05', '1998-06-20', 1, 3, 4.40, 1),
('Bruno', 'Analista', 5200.75, 'TI', '2024-11-12', '1994-09-15', 2, 5, 4.60, 1),
('Carla', 'Gerente', 9500.00, 'TI', '2023-07-01', '1989-12-05', 3, 12, 4.85, 1),
('Diego', 'Desenvolvedor', 4700.00, 'TI', '2025-03-10', '1996-08-30', 1, 2, 4.25, 1),
('Elisa', 'Analista', 5000.00, 'TI', '2024-09-18', '1993-04-22', 2, 6, 4.50, 1),
('Fernando', 'Desenvolvedor', 8000.00, 'TI', '2022-06-12', '1988-03-14', 6, 15, 4.99, 1),
('Gabriela', 'Gerente', 12000.00, 'TI', '2021-01-20', '1985-07-09', 7, 20, 4.99, 1),
('Hugo', 'Arquiteto', 15000.00, 'TI', '2020-09-05', '1982-11-30', 8, 25, 4.99, 1),
('Isabela', 'Especialista', 18000.00, 'TI', '2019-04-18', '1980-02-22', 9, 30, 4.99, 1),
('João', 'Especialista', 20000.00, 'TI', '2018-07-10', '1978-05-11', 10, 35, 4.99, 1),
('Lucas', 'Desenvolvedor', 4600.00, 'TI', '2025-04-01', '1997-12-10', 1, 3, 4.30, 0),
('Patrícia', 'Analista', 5100.50, 'TI', '2024-08-15', '1994-11-05', 2, 5, 4.40, 0),
('Renato', 'Gerente', 9800.00, 'TI', '2023-06-20', '1989-03-22', 3, 12, 4.60, 0),
('Sofia', 'Desenvolvedora', 4700.75, 'TI', '2025-02-28', '1998-07-14', 1, 2, 4.20, 0),
('Thiago', 'Analista', 5300.00, 'TI', '2024-10-10', '1993-05-30', 2, 6, 4.50, 0),
('Beatriz', 'Coordenadora', 7000.00, 'RH', '2023-03-01', '1992-05-10', 4, 8, 4.50, 1),
('Marcelo', 'Assistente', 4000.00, 'RH', '2024-06-12', '1996-08-20', 2, 5, 4.20, 1),
('Fernanda', 'Analista', 5500.00, 'Marketing', '2024-01-20', '1993-11-15', 3, 7, 4.40, 1),
('Rodrigo', 'Gerente', 11000.00, 'Marketing', '2023-07-10', '1988-02-05', 5, 12, 4.70, 1),
('Larissa', 'Contadora', 6000.00, 'Financeiro', '2024-04-18', '1990-09-22', 4, 10, 4.60, 1);

SELECT * FROM funcionarios;

-- Atividade 1: Classificação Salarial
SELECT 
    nome,
    salario,
    CASE
        WHEN salario <= 3000 THEN 'Baixo'
        WHEN salario BETWEEN 3001 AND 6000 THEN 'Médio'
        WHEN salario BETWEEN 6001 AND 10000 THEN 'Alto'
        ELSE 'Executivo'
    END AS categoria_salarial
FROM funcionarios
ORDER BY salario DESC;

-- Atividade 2: Análise de Experiência
SELECT 
    nome,
    nivel_experiencia,
    CASE
        WHEN nivel_experiencia BETWEEN 1 AND 2 THEN 'Júnior'
        WHEN nivel_experiencia BETWEEN 3 AND 5 THEN 'Pleno'
        WHEN nivel_experiencia BETWEEN 6 AND 8 THEN 'Sênior'
        ELSE 'Especialista'
    END AS nivel_hierarquico
FROM funcionarios
ORDER BY nivel_experiencia DESC;

-- Atividade 3: Status de Carreira
SELECT 
    nome,
    data_admissao,
    DATEDIFF(YEAR, data_admissao, GETDATE()) AS anos_empresa,
    CASE
        WHEN DATEDIFF(YEAR, data_admissao, GETDATE()) < 1 THEN 'Novato'
        WHEN DATEDIFF(YEAR, data_admissao, GETDATE()) BETWEEN 1 AND 3 THEN 'Consolidado'
        WHEN DATEDIFF(YEAR, data_admissao, GETDATE()) BETWEEN 4 AND 6 THEN 'Experiente'
        ELSE 'Veterano'
    END AS status_carreira
FROM funcionarios
ORDER BY anos_empresa DESC;

-- Atividade 4: Bonificação por Desempenho
SELECT 
    nome,
    salario,
    ultima_avaliacao,
    CASE
        WHEN ultima_avaliacao >= 4.5 THEN salario * 0.20
        WHEN ultima_avaliacao BETWEEN 4.0 AND 4.4 THEN salario * 0.15
        WHEN ultima_avaliacao BETWEEN 3.5 AND 3.9 THEN salario * 0.10
        ELSE 0
    END AS bonus,
    IIF(ultima_avaliacao >= 4.0, 'Bônus Aprovado', 'Sem Bônus') AS status_bonus
FROM funcionarios
ORDER BY bonus DESC;

-- Atividade 5: Prioridade de Promoção
SELECT 
    nome,
    nivel_experiencia,
    ultima_avaliacao,
    projetos_concluidos,
    CASE
        WHEN nivel_experiencia >= 6 AND ultima_avaliacao >= 4.0 AND projetos_concluidos > 5 THEN 'Alta Prioridade'
        WHEN nivel_experiencia BETWEEN 3 AND 5 AND ultima_avaliacao >= 3.8 THEN 'Média Prioridade'
        ELSE 'Baixa Prioridade'
    END AS prioridade_promocao,
    IIF(nivel_experiencia >= 6 AND projetos_concluidos > 10, 'Promoção Imediata', 'Análise Contínua') AS recomendacao_rh
FROM funcionarios
ORDER BY prioridade_promocao;

-- Atividade 6: Faixa Etária
SELECT 
    nome,
    data_nascimento,
    DATEDIFF(YEAR, data_nascimento, GETDATE()) AS idade,
    CASE
        WHEN DATEDIFF(YEAR, data_nascimento, GETDATE()) <= 25 THEN 'Jovem'
        WHEN DATEDIFF(YEAR, data_nascimento, GETDATE()) BETWEEN 26 AND 35 THEN 'Adulto Jovem'
        WHEN DATEDIFF(YEAR, data_nascimento, GETDATE()) BETWEEN 36 AND 45 THEN 'Adulto'
        WHEN DATEDIFF(YEAR, data_nascimento, GETDATE()) BETWEEN 46 AND 55 THEN 'Experiente'
        ELSE 'Sênior'
    END AS faixa_etaria
FROM funcionarios
ORDER BY idade DESC;

-- Atividade 7: Status de Atividade
SELECT 
    nome,
    ativo,
    IIF(ativo = 1, 'Ativo', 'Inativo') AS status_funcionario,
    IIF(ativo = 1 AND DATEDIFF(YEAR, data_admissao, GETDATE()) > 2, 
        'Funcionário Consolidado', 
        IIF(ativo = 1, 'Em Adaptação', 'Desligado')) AS detalhe_status
FROM funcionarios
ORDER BY ativo DESC, nome;

-- Atividade 8: Categoria por Departamento e Cargo
SELECT 
    nome,
    departamento,
    cargo,
    CASE
        WHEN departamento = 'TI' AND cargo LIKE '%Senior%' THEN 'TI Sênior'
        WHEN departamento = 'TI' AND cargo LIKE '%Junior%' THEN 'TI Júnior'
        WHEN departamento = 'Vendas' AND salario > 5000 THEN 'Vendas Premium'
        WHEN departamento = 'Vendas' THEN 'Vendas Standard'
        WHEN departamento = 'RH' AND nivel_experiencia > 5 THEN 'RH Estratégico'
        WHEN departamento = 'RH' THEN 'RH Operacional'
        ELSE 'Outros Departamentos'
    END AS categoria_rh,
    IIF(departamento IN ('TI', 'Engenharia') AND nivel_experiencia > 5,
        'Técnico Especializado',
        'Técnico Geral') AS perfil_tecnico
FROM funcionarios
ORDER BY departamento, categoria_rh;