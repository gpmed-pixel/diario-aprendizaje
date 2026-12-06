--Ej.17. Lista de todas las ventas con la fecha, el nombre del cliente y la cantidad. Se esperan 30 registros que son las ventas registradas en el fichero de ventas.csv
SELECT a.fecha, b.nombre AS nombre_cliente, a.cantidad 
FROM 'sql/datos/ventas.csv' AS a
INNER JOIN 'sql/datos/clientes.csv' AS b
ON a.id_cliente = b.id_cliente
ORDER BY a.fecha ASC;

--18. Lo mismo, añadiendo el nombre del producto. Son dos JOINs en la misma consulta. Se esperan 30 registros pues son las ventas del fichero de ventas
SELECT a.fecha, b.nombre AS nombre_cliente, c.descripcion AS nombre_producto, a.cantidad 
FROM 'sql/datos/ventas.csv' AS a
INNER JOIN 'sql/datos/clientes.csv' AS b
ON a.id_cliente = b.id_cliente
INNER JOIN 'sql/datos/productos.csv' AS c
ON a.id_producto = c.id_producto
ORDER BY a.fecha ASC;

--19. Importe total (cantidad × precio) por cliente, mostrando el nombre y ordenado de mayor a menor. Se esperan 7 registros que son los clientes que tiene ventas. Solo un cliente no presenta ventas por lo que queda fuera en la consulta
SELECT b.nombre AS nombre_cliente, sum(c.precio_unitario * a.cantidad) AS importe_total
FROM 'sql/datos/ventas.csv' AS a
INNER JOIN 'sql/datos/clientes.csv' AS b
ON a.id_cliente = b.id_cliente
INNER JOIN 'sql/datos/productos.csv' AS c
ON a.id_producto = c.id_producto 
GROUP BY b.nombre
ORDER BY sum(c.precio_unitario * a.cantidad) DESC;

--20. Todos los clientes con su número de ventas, también los que no tienen ninguna. El que no tiene ventas tiene que salir con 0, no con 1. Se esperan 8 registros en esta consulta que son la cantidad de clientes.
---Pista: te vas a encontrar con la lección del ejercicio 15.
SELECT b.nombre AS nombre_cliente, count(a.id_venta) AS total_ventas
FROM 'sql/datos/clientes.csv' AS b
LEFT JOIN 'sql/datos/ventas.csv' AS a
ON b.id_cliente = a.id_cliente
GROUP BY b.nombre
ORDER BY b.nombre;

--21. Clientes que no tienen ninguna venta. Hay que usar un JOIN, no NOT IN. Se espera solo un registro pues existe un solo cliente sin venta
SELECT b.nombre AS nombre_cliente, count(a.id_venta) AS total_ventas
FROM 'sql/datos/clientes.csv' AS b
LEFT JOIN 'sql/datos/ventas.csv' AS a
ON b.id_cliente =  a.id_cliente
GROUP BY b.nombre
HAVING count(a.id_venta)<1;

--VERSION 2:
SELECT b.nombre AS nombre_cliente,
FROM 'sql/datos/clientes.csv' AS b
LEFT JOIN 'sql/datos/ventas.csv' AS a
ON b.id_cliente =  a.id_cliente
WHERE a.id_venta IS NULL
GROUP BY b.nombre; 

--22. Importe total por ciudad. Antes de ejecutar, escribe qué crees que pasará con el cliente que no tiene ciudad. Después, comprueba si acertaste. Saldrá la ciudad como null. Se esperan 7 registros pues el cliente de Valladolid no tuvo ventas.
SELECT a.ciudad, sum(b.importe) AS importe_total
FROM 'sql/datos/clientes.csv' AS a
INNER JOIN 'sql/datos/ventas.csv' AS b
ON a.id_cliente = b.id_cliente
GROUP BY a.ciudad
ORDER BY sum(b.importe) DESC;

--23. ¿Hay algún producto que no se haya vendido nunca? Escribe tu predicción antes de ejecutar. Si sale 0 filas, explica en el comentario por qué ese resultado también es válido. No se esperan registros
--No hay ningún producto que no se haya vendido, la consulta devuelve 0 filas porque al hacer left join y filtar por las ventas que son null(se asigna null en caso de no encontrar valor) no encuentra registros que cumplan esa condición.
SELECT a.descripcion AS producto
FROM 'sql/datos/productos.csv' AS a
LEFT JOIN 'sql/datos/ventas.csv' AS b
ON a.id_producto = b.id_producto
WHERE b.id_venta IS NULL;

