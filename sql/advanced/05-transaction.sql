-- Es un grupo de operaciones que se ejecutan como si fueran una sola: o se hacen todas, o no se hace ninguna.

-- Consultamos el dato actual 

SELECT user_id, first_name, age FROM users WHERE user_id = 1;

-- Cambiamos el dato para luego hacer el rollback
START TRANSACTION;

UPDATE users SET age = 26 WHERE user_id = 1;

SELECT user_id, first_name, age FROM users WHERE user_id = 1;

-- Se hace el rollback para que quede como antes.

ROLLBACK;

-- Si estamos seguros del cambio, se ejecuta el commit para guardar el cambio. No se puede hacer rollback una vez hecho el commit.

COMMIT;

