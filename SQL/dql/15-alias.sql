-- Se usa para asignar un nombre temporal a una columna o al resultado de una consulta.

SELECT first_name, init_date AS 'Fecha de inicio en programacion'FROM users WHERE age BETWEEN 20 AND 30;

SELECT first_name , init_date AS "Fecha de inicio en programacion" FROM users WHERE first_name = "Laura";

SELECT CONCAT('Nombre: ', first_name,' ','Apellido: ', last_name) From users;

SELECT CONCAT('Nombre: ', first_name,' ','Apellido: ', last_name) AS 'Nombre completo' From users;