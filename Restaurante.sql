create database Restaurante_Sabor_Elegante;

create table Categoria (
	Id_Categoria int primary key auto_increment,
    Nome_Categoria varchar (50) not null unique
);

create table Mesa (
	Id_Mesa int primary key auto_increment,
    Numero_Mesa int not null unique,
    Capacidade int not null,
    Status_Mesa Enum('Livre','Ocupada','Reservada') not null
);

create table Produto (
	Id_Produto int primary key auto_increment,
    Nome_Produto varchar (100) not null,
    Descrição text,
    Preço decimal (10,2) not null,
    Id_Categoria int,
    foreign key (Id_Categoria) references Categoria (Id_Categoria)
);

create table Pedidos (
	Id_Pedido int primary key auto_increment,
    Data_Hora_Abertura datetime not null,
    Status_Pedido enum('Aberto','Em Preparo','Pronto','Fechado') not null,
    Tipo_Pedido enum ('Mesa','Delivery') not null,
    ID_Mesa int,
    constraint fk_pedido_Mesa
    foreign key (ID_Mesa) references Mesa (Id_Mesa)
);

create table Item_Pedidos (
	Id_Pedido int not null,
    Id_Produto int not null ,
    Quantidade int not null,
    Preço_Unitario_Registro decimal (10,2) not null,
    Observações text,
    primary key (Id_Pedido,Id_Produto),
    constraint fk_Item_Pedidos_Pedido
    foreign key (Id_Pedido) references Pedidos(Id_Pedido),
	constraint fk_Item_Pedidos_Produto
    foreign key (Id_Produto) references Produto(Id_Produto)
);

create table Reserva (
	Id_Reserva int primary key auto_increment,
    Nome_Cliente varchar (100) not null,
    Telefone_Cliente int,
    Data_Hora_Reserva datetime not null,
    Id_Mesa int not null,
    foreign key (Id_Mesa) references Mesa (Id_Mesa)
);

create table Compras (
	Id_Compra int primary key auto_increment,
    Data_Hora_Fechamento datetime not null,
    Valor_Total decimal (10,2) not null,
    Forma_Pagamento varchar (50) not null,
    Id_Pedido int,
    foreign key (Id_Pedido) references Pedidos(Id_Pedido)
);

INSERT INTO Categoria (Nome_Categoria) 
VALUES
('Bebidas'),
('Lanches'),
('Sobremesas'),
('Massas'),
('Carnes'),
('Aperitivos'),
('Saladas'),
('Pizzas'),
('Peixes'),
('Sucos Naturais');

INSERT INTO Mesa (Numero_Mesa, Capacidade, Status_Mesa) 
VALUES
(1, 4, 'Livre'),
(2, 2, 'Ocupada'),
(3, 6, 'Reservada'),
(4, 4, 'Livre'),
(5, 8, 'Livre'),
(6, 2, 'Ocupada'),
(7, 4, 'Livre'),
(8, 6, 'Reservada'),
(9, 4, 'Livre'),
(10, 2, 'Livre');

INSERT INTO Produto (Nome_Produto, Descrição, Preço, Id_Categoria) 
VALUES
('Coca-Cola Lata', 'Refrigerante 350ml', 6.00, 1),
('Suco de Laranja', 'Suco natural 300ml', 8.00, 10),
('X-Burger', 'Hambúrguer com queijo e molho especial', 18.50, 2),
('Batata Frita', 'Porção média', 12.00, 6),
('Picanha Grelhada', 'Com arroz, feijão e farofa', 45.00, 5),
('Espaguete à Bolonhesa', 'Com molho de carne e parmesão', 32.00, 4),
('Pizza Margherita', 'Mussarela, tomate e manjericão', 42.00, 8),
('Salada Caesar', 'Com frango e molho especial', 25.00, 7),
('Pudim de Leite', 'Sobremesa tradicional', 10.00, 3),
('Filé de Salmão', 'Com legumes e arroz', 48.00, 9);

INSERT INTO Pedidos (Data_Hora_Abertura, Status_Pedido, Tipo_Pedido, ID_Mesa) 
VALUES
('2025-10-28 11:00:00', 'Aberto', 'Mesa', 2),
('2025-10-28 11:15:00', 'Em Preparo', 'Mesa', 6),
('2025-10-28 12:00:00', 'Pronto', 'Mesa', 3),
('2025-10-28 12:10:00', 'Fechado', 'Mesa', 1),
('2025-10-28 12:30:00', 'Aberto', 'Delivery', NULL),
('2025-10-28 12:45:00', 'Aberto', 'Mesa', 4),
('2025-10-28 13:00:00', 'Em Preparo', 'Mesa', 8),
('2025-10-28 13:15:00', 'Aberto', 'Mesa', 5),
('2025-10-28 13:30:00', 'Fechado', 'Delivery', NULL),
('2025-10-28 13:45:00', 'Aberto', 'Mesa', 9);

INSERT INTO Item_Pedidos (Id_Pedido, Id_Produto, Quantidade, Preço_Unitario_Registro, Observações) 
VALUES
(1, 3, 2, 18.50, 'Sem cebola'),
(1, 1, 2, 6.00, 'Gelada'),
(2, 5, 1, 45.00, 'Ao ponto'),
(3, 7, 1, 42.00, 'Com borda recheada'),
(4, 9, 2, 10.00, 'Leve calda extra'),
(5, 2, 1, 8.00, 'Sem açúcar'),
(6, 4, 1, 12.00, 'Mais crocante'),
(7, 6, 1, 32.00, 'Molho extra'),
(8, 10, 1, 48.00, 'Bem passado'),
(9, 8, 2, 25.00, 'Molho à parte');

INSERT INTO Reserva (Nome_Cliente, Telefone_Cliente, Data_Hora_Reserva, Id_Mesa) 
VALUES
('Maria Silva', 11988887777, '2025-10-28 19:00:00', 3),
('João Pereira', 11977776666, '2025-10-28 20:00:00', 8),
('Carlos Souza', 11966665555, '2025-10-29 18:30:00', 5),
('Ana Costa', 11955554444, '2025-10-29 19:30:00', 9),
('Fernanda Lima', 11944443333, '2025-10-30 20:00:00', 10),
('Ricardo Alves', 11933332222, '2025-10-30 21:00:00', 4),
('Paula Dias', 11922221111, '2025-10-31 19:00:00', 2),
('Gustavo Rocha', 11911110000, '2025-10-31 20:00:00', 6),
('Tatiane Moraes', 11899998888, '2025-11-01 18:00:00', 7),
('Lucas Mendes', 11888887777, '2025-11-01 21:00:00', 1);

INSERT INTO Compras (Data_Hora_Fechamento, Valor_Total, Forma_Pagamento, Id_Pedido) VALUES
('2025-10-28 13:00:00', 49.00, 'Crédito', 4),
('2025-10-28 14:00:00', 50.00, 'Débito', 3),
('2025-10-28 14:30:00', 78.00, 'Pix', 9),
('2025-10-28 15:00:00', 90.00, 'Crédito', 2),
('2025-10-28 15:30:00', 65.00, 'Dinheiro', 1),
('2025-10-28 16:00:00', 80.00, 'Pix', 5),
('2025-10-28 16:30:00', 120.00, 'Crédito', 6),
('2025-10-28 17:00:00', 95.00, 'Débito', 7),
('2025-10-28 17:30:00', 70.00, 'Pix', 8),
('2025-10-28 18:00:00', 85.00, 'Crédito', 10);

select * from Categoria;
select * from Produto;
select * from Compras;
select * from Mesa;
select * from Pedidos;

#01 - Análise Desempenho do Cardápio (Vendas por Categoria)
select 
	C.Nome_Categoria,
		Sum(IP.Quantidade) as Total_Itens_Vendidos,
        Sum(IP.Quantidade * IP.Preço_Unitario_Registro) as Receita_Bruta_por_Categoria
from
	Categoria C
join
	Produto P on C.Id_Categoria = P.Id_Categoria
join
	Item_Pedidos IP on P.Id_Produto = IP.Id_Produto
group by
	C.Nome_Categoria
order by
	Receita_Bruta_por_Categoria desc;
    
#02 Eficiência de Mesas e Tempo de Ocupação
SELECT 
    M.Numero_Mesa,
    COUNT(P.Id_Pedido) AS 'Total Pedidos Fechados',
    AVG(TIMESTAMPDIFF(MINUTE, P.Data_Hora_Abertura, CO.Data_Hora_Fechamento)) AS 'Media Tempo de Ocupação por Minutos',
    SUM(CO.Valor_Total) AS Faturamento_Total
FROM 
    Mesa M
JOIN 
    Pedidos P ON M.Id_Mesa = P.Id_Mesa
JOIN 
    Compras CO ON P.Id_Pedido = CO.Id_Pedido
GROUP BY  
    M.Numero_Mesa
ORDER BY  
    Faturamento_Total DESC
LIMIT 0, 1000;

#3 Detalhe Completo do Pedido e Valor Final
SELECT  
    PE.Id_Pedido,
    PE.Data_Hora_Abertura,
    M.Numero_Mesa,
    PR.Nome_Produto,
    IP.Quantidade,
    IP.Preço_Unitario_Registro,
    (IP.Quantidade * IP.Preço_Unitario_Registro) AS 'SubTotal_Item',
    CO.Valor_Total AS 'Valor Final Comanda',
    CO.Forma_Pagamento
FROM  
    Pedidos PE
JOIN  
    Mesa M ON PE.Id_Mesa = M.Id_Mesa
JOIN  
    Item_Pedidos IP ON PE.Id_Pedido = IP.Id_Pedido
JOIN  
    Produto PR ON IP.Id_Produto = PR.Id_Produto
LEFT JOIN  
    Compras CO ON PE.Id_Pedido = CO.Id_Pedido
WHERE  
    PE.Id_Pedido = 5;
    
SELECT * FROM Pedidos WHERE Id_Pedido = 5;
SELECT * FROM Item_Pedidos WHERE Id_Pedido = 5;
SELECT * FROM Compras WHERE Id_Pedido = 5;
SELECT PE.Id_Pedido, PE.Status_Pedido
FROM Pedidos PE;








        









    
    

