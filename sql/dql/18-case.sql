-- Un Case lanza una logica concreta en funcion de una condicion.
-- CASE es una estructura condicional que permite devolver un resultado diferente dependiendo de si se cumplen determinadas condiciones.

SELECT *,
CASE
	WHEN age > 17 THEN 'Es mayor de edad'
    ELSE 'Es menor de edad'
END AS agetext
FROM users;


SELECT *,
CASE
	WHEN age > 17 THEN TRUE
    ELSE FALSE
END AS '¿Es mayor de edad?'
FROM users;


SELECT *,
CASE
	WHEN age > 18 THEN 'Es mayor de edad'
	WHEN age = 18 THEN 'Primer año de mayoria de edad'
    ELSE 'Es menor de edad'
END AS agetext
FROM users;
