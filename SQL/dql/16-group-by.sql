-- GROUP BY agrupa los datos según el campo indicado.
-- Por sí solo no cuenta ni realiza cálculos. Normalmente se combina con funciones de agregación como COUNT(), AVG(), SUM(), MIN() y MAX().

SELECT MAX(age) FROM users GROUP BY age;

SELECT COUNT(age), age FROM users GROUP BY age;

SELECT COUNT(age), age FROM users GROUP BY age ORDER BY age ASC;

SELECT COUNT(age), age FROM users WHERE age>15 GROUP BY age ORDER BY age ASC;