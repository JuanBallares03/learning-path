-- Se usan como condicionales.

SELECT * FROM users WHERE NOT email = 'abc@gmail.com';

SELECT * FROM users WHERE NOT email = 'abc@gmail.com' AND age=8;

SELECT * FROM users WHERE NOT email = 'abc@gmail.com' OR age=21;