-- Permite encontrar los datos de esa tabla, siempre que nos basemos en el indice.
-- Lo hace de forma mas rapida, mejorando el rendmiento y la busqueda.
-- Funciona de manera similar al índice de un libro.
-- Las Primary Keys crean índices automáticamente.
-- Un índice es una estructura que permite localizar registros de manera más rápida dentro de una tabla.

-- Forma de crear indices.
CREATE INDEX idx_first_name ON users(first_name);

CREATE UNIQUE INDEX idx_first_name ON users(first_name);

CREATE UNIQUE INDEX idx_first_name_last_name  ON users(first_name,last_name);

-- Eliminar indice
DROP INDEX idx_first_name ON users;

