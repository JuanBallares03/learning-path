-- Es un comando que nos sirve para obtener los datos comunes de dos tablas o mas.

-- Trae todos los datos de ambas tablas sin mas.

SELECT * FROM users 
INNER JOIN dni;

-- Inner Join de tabla 1:1
-- Se trae los datos que estan relacionados en ambas tablas mediante a user_id.

SELECT * FROM users 
INNER JOIN dni
ON users.user_id = dni.user_id;


SELECT * FROM users 
JOIN dni
ON users.user_id = dni.user_id;

SELECT * FROM users 
INNER JOIN dni
ON users.user_id = dni.user_id
ORDER BY age DESC;


SELECT first_name ,dni_number FROM users 
INNER JOIN dni
ON users.user_id = dni.user_id
ORDER BY age ASC; 


-- Inner Join tabla 1:N
Select * FROM users
JOIN companies
ON users.company_id = companies.company_id;

Select * FROM companies
JOIN users
ON users.company_id = companies.company_id;

Select companies.name_company , users.first_name FROM users
JOIN companies
ON users.company_id = companies.company_id;


-- Inner join tabla N:M

SELECT users.first_name , name_language
FROM users_languages
JOIN users
ON users.user_id = users_languages.user_id 
JOIN languages 
ON languages.language_id = users_languages.language_id;

-- Otro ejemplo de join

SELECT users.first_name , name_language
FROM users
JOIN users_languages
ON users_languages.user_id = users.user_id 
JOIN languages 
ON languages.language_id = users_languages.language_id;
