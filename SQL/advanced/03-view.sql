-- Es una representacion virtual de una o mas tablas. Es el resultado de una consulta como se representaria en formato.
-- Se usa para simplicar consultas complejas.

-- A diferencia de indice que muestra una busqueda de manera mas rapida,la vista guarda una consulta como si fuera una tabla, permitiendo reutilizar consultas.

CREATE VIEW v_adult_users AS
SELECT first_name, age
FROM users
WHERE age >= 18;

SELECT * FROM  v_adult_users;

-- Eliminar

DROP VIEW v_adult_users;

