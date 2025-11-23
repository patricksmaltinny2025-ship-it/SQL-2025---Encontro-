-- 01 - Consulte pokemons lendários da terceira e quarta geração
SELECT Name, Generation, Legendary
FROM pokemon WHERE Legendary = 1 AND Generation BETWEEN 3 AND 4;

-- 02 - Consulte os pokemons de tipo 1 Fogo (fire)
SELECT Name, Type_1 FROM pokemon WHERE Type_1 = 'Fire';

-- 03 - Consulte os 3 pokemons lendários com maior ataque
SELECT TOP 3 Name, Attack, Legendary FROM pokemon WHERE Legendary = 1 ORDER BY Attack DESC;
SELECT TOP 3 Name, Sp_Atk, Legendary FROM pokemon WHERE Legendary = 1 ORDER BY Sp_Atk DESC;

-- 04 - Consulte os 5 pokemons com mais vida da primeira geração
SELECT TOP 5 Name, HP, Generation FROM pokemon WHERE Generation = 1 ORDER BY HP DESC;

-- 05 - Consulte todos os pokemons que possue Mega no nome em ordem alfabetica
SELECT Name FROM pokemon WHERE Name like '%Mega%' OR Name like '%Primal%' ORDER BY Name;

-- 06 - Consulte os 10 ultimos pokemons desta pokedex
SELECT TOP 10 * FROM pokemon ORDER BY ID DESC;

-- 07 - Consulte o seu pokemon favorito!
SELECT * FROM pokemon WHERE Name LIKE '%zygarde%';