-- EL right join trae los datos que tienen en comun y los de datos de la derecha
-- Igual que con el left join, la primera tabla es la que se toma, en este caso la primera vendria siendo la de la derecha. 

SELECT * FROM users 
RIGHT JOIN dni
ON users.user_id = dni.user_id;

SELECT first_name, dni_number FROM users 
RIGHT JOIN dni
ON users.user_id = dni.user_id;

SELECT first_name, dni_number FROM dni
RIGHT JOIN users
ON users.user_id = dni.user_id;

SELECT users.first_name , name_language
FROM users
RIGHT JOIN users_languages ON users_languages.user_id = users.user_id 
RIGHT JOIN languages  ON languages.language_id = users_languages.language_id;
