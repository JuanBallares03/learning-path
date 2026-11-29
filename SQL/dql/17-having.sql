-- HAVING permite establecer condiciones sobre valores que ya fueron procesados o calculados por funciones de agregación como COUNT(), AVG(), SUM(), MIN() y MAX().
-- Filtra resultados agregados después de usar COUNT, AVG, SUM, etc.

SELECT COUNT(age) FROM users HAVING COUNT(age)>3;