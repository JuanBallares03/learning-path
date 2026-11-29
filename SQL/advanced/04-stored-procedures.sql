-- Es un bloque de código SQL guardado que puede recibir parámetros, logica y hacer practicamente de todo.

DELIMITER //
CREATE PROCEDURE p_all_users()
BEGIN
  SELECT * FROM users; 
END //

-- Consulta 
CALL p_all_users;

-- Parametros
DELIMITER //
CREATE PROCEDURE p_age_users(IN age_param int)
BEGIN
  SELECT * FROM users WHERE age = age_param;
END //

DELIMITER ;

-- Consulta 
CALL p_age_users(20);

-- Eliminar
DROP PROCEDURE p_age_users;