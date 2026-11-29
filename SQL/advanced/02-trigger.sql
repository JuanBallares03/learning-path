-- Un Trigger es un disparador que se ejecuta automáticamente cuando ocurre un evento específico en una tabla.

CREATE TABLE `hello_mysql`.`email_history` (
    `email_history_id` INT NOT NULL AUTO_INCREMENT,
    `user_id` INT NOT NULL,
    `email` VARCHAR(100) NULL,
    PRIMARY KEY (`email_history_id`),
    UNIQUE INDEX `email_history_id_UNIQUE` (`email_history_id` ASC) VISIBLE
);


delimiter |

CREATE TRIGGER tg_email
AFTER UPDATE ON users
FOR EACH ROW
BEGIN
	IF OLD.email <> NEW.email THEN 
    INSERT INTO email_history(user_id,email)
    VALUES(OLD.user_id , OLD.email	);
    END IF;
END; 

|

delimiter ;


-- Prueba
UPDATE users set email = 'Company@gmail.com' WHERE user_id = 1;
SELECT * FROM  users;
SELECT * FROM email_history;

-- Eliminar

DROP TRIGGER tg_email;
