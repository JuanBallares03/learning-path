-- El WHERE es una condición de busqueda que filtra los datos que cumplan dicho parametro.

SELECT * FROM users WHERE age = 2;

SELECT first_name FROM users WHERE age = 20;

SELECT DISTINCT first_name FROM users WHERE age = 20;

SELECT DISTINCT age FROM users WHERE age = 20;