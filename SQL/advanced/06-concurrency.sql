-- CONCURRENCIA: varias transacciones trabajan al mismo tiempo sobre los mismos datos.
-- Si dos intentan modificar la misma fila, el motor la bloquea: la segunda espera
-- a que la primera haga COMMIT o ROLLBACK. Así se evitan inconsistencias.

-- DEADLOCK: dos transacciones se esperan entre sí (cada una tiene bloqueado lo que
-- la otra necesita) y ninguna puede avanzar. El motor lo detecta automáticamente,
-- hace ROLLBACK de una (la víctima) y deja continuar a la otra.

-- LECTURA SUCIA: una transacción lee datos que otra modificó pero aún no confirma.
-- Si la otra hace ROLLBACK, el dato leído nunca existió.
--la lectura sucia solo pasa con el nivel de aislamiento READ UNCOMMITTED. MySQL usa REPEATABLE READ por defecto, y ahí no ocurre.