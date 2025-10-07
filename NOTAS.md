- Las consultas se ejecutan parcialmente en remoto: **PostgreSQL envía al servidor remoto el *plan de ejecución parcial* (pushdown),** por lo que el rendimiento, al menos en lecturas suele se bueno.
- Las escrituras remotas tienen más latencia y limitaciones.
- Influirá mucho la calidad de la red entre ambas bases de datos.

```sql
-- Ejemplo de consulta "local"
SELECT id_pedido, id_cliente, fecha_pedido, estado, total, direccion_envio, notas
	FROM public.pedidos;

-- 1. Activar la extensión
CREATE EXTENSION postgres_fdw;

-- 2. Crear un "servidor remoto" apuntando a la otra db
CREATE SERVER archivedb_srv
  FOREIGN DATA WRAPPER postgres_fdw
  OPTIONS (host 'archivedb', dbname 'archivedb', port '5432');

-- 3. Crear un mapeo de usuario
CREATE USER MAPPING FOR CURRENT_USER
  SERVER archivedb_srv
  OPTIONS (user 'postgres', password 'postgres');

-- 4. Crear el esquema archivo en local (en maindb)
CREATE SCHEMA archivo
    AUTHORIZATION postgres;

-- 4. Importar o definir una tabla remota
IMPORT FOREIGN SCHEMA public
  FROM SERVER archivedb_srv
  INTO archivo;

-- Ejemplo de consulta al archivo
SELECT id_pedido, id_cliente, fecha_pedido, estado, total, direccion_envio, notas
	FROM archivo.pedidos;

-- Ejemplo de cosulta con union entre archivo y local
EXPLAIN ANALYZE SELECT id_pedido, id_cliente, fecha_pedido, estado, total, direccion_envio, notas
	FROM public.pedidos
	UNION
SELECT id_pedido, id_cliente, fecha_pedido, estado, total, direccion_envio, notas
	FROM archivo.pedidos ORDER BY fecha_pedido;
```