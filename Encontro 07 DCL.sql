# Básicos da DCL
-- ESCREVER E EXECUTAR O USE!!!! DO SEU BANCO DE DADOS!!
USE DB_ProfPedroAugusto;

CREATE USER '03358bPedroAugusto'@'%' IDENTIFIED BY '@Senha123';
-- cria o usuário acima com a senha vindo após o IDENTIFIED BY

GRANT ALL PRIVILEGES ON DB_ProfPedroAugusto TO '03358bPedroAugusto'@'%';
-- garante todos os privilegios ao banco de dados DB_ProfPedroAugusto ao usuário acima (dentro das aspas)

/*
Comentário de
Linhas múltiplas
*/