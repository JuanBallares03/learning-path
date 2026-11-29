-- Este left join se trae todos los campos de la tabla de la izquierda y los que tienen en comun. 
-- En este caso la tabla de la izquierda es la que se consulta primero

SELECT * FROM users 
LEFT JOIN dni
ON users.user_id = dni.user_id;

SELECT first_name, dni_number FROM users 
LEFT JOIN dni
ON users.user_id = dni.user_id;

SELECT first_name, dni_number FROM dni
LEFT JOIN users
ON users.user_id = dni.user_id;

SELECT users.first_name , name_language
FROM users
LEFT JOIN users_languages ON users_languages.user_id = users.user_id 
LEFT JOIN languages  ON languages.language_id = users_languages.language_id;

