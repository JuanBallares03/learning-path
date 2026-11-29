-- El ORDER BY como su nombre lo dice, se usa para ordenar segun el criterio que le pasemos.

SELECT * FROM users ORDER BY age;

SELECT * FROM users ORDER BY age DESC;

SELECT * FROM users ORDER BY age ASC;

SELECT * FROM users WHERE email = 'abc@gmail.com' ORDER BY age DESC; 

SELECT first_name FROM users WHERE email = 'abc@gmail.com' ORDER BY age DESC; 