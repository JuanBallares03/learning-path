-- El LIKE se usa como condición de búsqueda flexible, no estricta como seria el =
-- Este simbolo % nos permite que todo lo que este antes de el, nos de igual.

SELECT * FROM users WHERE email LIKE '%gmail.com';

SELECT * FROM users WHERE email LIKE 'abc%';

SELECT * FROM users WHERE email LIKE '%@%';

