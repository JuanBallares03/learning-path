# Relaciones tablas

Relación entre PK y FK
Generalmente las relaciones se crean entre una Primary Key (PK) y una Foreign Key (FK).
La PK pertenece a la tabla principal y actúa como identificador único.
La FK es un campo que almacena el valor de una PK perteneciente a otra tabla.
La FK no identifica registros de su propia tabla, sino que sirve para conectar una tabla con otra.

¿Cómo identificar una relación?

1:1 La Foreign Key debe ser única dentro de la tabla donde se encuentra.
1:N La Foreign Key puede repetirse múltiples veces dentro de la tabla donde se encuentra.

N:M
Self Reference

La Foreign Key no puede repetirse (UNIQUE).


La Foreign Key puede repetirse múltiples veces.

## Relacion uno a uno (1:1)

Esta relacion se usa para relacionar un registro unicamente con otro.

**Ejemplo**: Un usuario solo puede tener un numero de cedula.

## Relacion uno a muchos (1:N)

Se utiliza para relacionar un registro de una tabla con varios registros de otra tabla.
**Ejemplo**: Una empresa puede tener muchos empleados.

## Relacion muchos a muchos(:N:N)

Se emplea principalmente cuando se quiere relacionar muchos registros de una tabla con otra.
**Ejemplo**: Muchos programadores pueden conocer muchos lenguajes.
**Tener en cuenta** en cuenta: Esta relación normalmente requiere una tabla intermedia que almacene las llaves foráneas de ambas tablas.
## Relacion autoreferencia(Table A → Table A)

Se utiliza cuando una tabla necesita relacionarse consigo misma.
**Ejemplo**: Un empleado puede tener un jefe, y ese jefe también es un empleado registrado en la misma tabla.
**tener en cuenta**: La relación suele realizarse mediante una Foreign Key que apunta a la Primary Key de la misma tabla.