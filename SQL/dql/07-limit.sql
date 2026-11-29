-- El LIMIT lo que hace es limitar el numero de registros que va devolver una consulta.

SELECT * FROM users LIMIT 2; 

SELECT * FROM users WHERE NOT email = 'abc@gmail.com' OR age=20 LIMIT 2;