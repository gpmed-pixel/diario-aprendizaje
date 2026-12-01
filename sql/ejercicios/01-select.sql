--Ej.1 Muestra todas las ventas:
SELECT * FROM 'sql/datos/ventas.csv';

--Ej.2 Muestra solo la fecha, el cliente y el importe de cada venta.:
SELECT fecha, id_cliente, importe FROM 'sql/datos/ventas.csv';

-- Ej.3 Muestra las ventas de más de 500 €.
SELECT * FROM 'sql/datos/ventas.csv' WHERE importe > 500;

--Ej.4 Muestra las ventas del cliente C003.:
SELECT * FROM 'sql/datos/ventas.csv' WHERE id_cliente = 'C003';

--Ej.5 Muestra las ventas de marzo de 2026.
SELECT * FROM 'sql/datos/ventas.csv' WHERE fecha >= '2026-03-01' AND fecha < '2026-04-01';

--Ej.6 Muestra los clientes de España ordenados por nombre.
SELECT * FROM 'sql/datos/clientes.csv' WHERE pais = 'España' ORDER BY nombre;

--Ej.7 Muestra las 5 ventas con mayor importe. Tendrás que buscar una palabra clave que todavía no hemos visto.
SELECT * FROM 'sql/datos/ventas.csv' ORDER BY importe DESC, id_venta ASC LIMIT 5;

--Ej.8 Muestra los clientes que no tienen ciudad. Ojo: lo más obvio no funciona. Averigua por qué antes de preguntarme.
-- Si se utiliza ciudad = NULL no arroja datos la tabla pues null no es un valor es una condición de ausencia de valor(El = se usa para comparar valores).
SELECT * FROM 'sql/datos/clientes.csv' WHERE ciudad IS NULL;

