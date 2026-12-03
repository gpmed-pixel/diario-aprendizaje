--Ej.17. Lista de todas las ventas con la fecha, el nombre del cliente y la cantidad.
SELECT a.id_venta, b.nombre AS nombre_cliente, a.cantidad 
FROM 'sql/datos/ventas.csv' AS a
INNER JOIN 'sql/datos/clientes.csv' AS b
ON a.id_cliente = b.id_cliente
ORDER BY a.id_venta ASC;

--18. Lo mismo, añadiendo el nombre del producto. Son dos JOINs en la misma consulta.
SELECT a.id_venta, b.nombre AS nombre_cliente, c.descripcion AS nombre_producto, a.cantidad 
FROM 'sql/datos/ventas.csv' AS a
INNER JOIN 'sql/datos/clientes.csv' AS b
ON a.id_cliente = b.id_cliente
INNER JOIN 'sql/datos/productos.csv' AS c
ON a.id_producto = c.id_producto
ORDER BY a.id_venta ASC;

--19. Importe total (cantidad × precio) por cliente, mostrando el nombre y ordenado de mayor a menor.
SELECT b.nombre AS nombre_cliente, sum(a.importe) AS importe_total
FROM 'sql/datos/ventas.csv' AS a
INNER JOIN 'sql/datos/clientes.csv' AS b
ON a.id_cliente = b.id_cliente
GROUP BY b.nombre
ORDER BY nombre ASC;

--20. Todos los clientes con su número de ventas, también los que no tienen ninguna. El que no tiene ventas tiene que salir con 0, no con 1.
---Pista: te vas a encontrar con la lección del ejercicio 15.
SELECT b.nombre AS nombre_cliente, count(a.id_venta) AS total_ventas
FROM 'sql/datos/clientes.csv' AS b
LEFT JOIN 'sql/datos/ventas.csv' AS a
ON b.id_cliente = a.id_cliente
GROUP BY b.nombre
ORDER BY b.nombre;

--21. Clientes que no tienen ninguna venta. Hay que usar un JOIN, no NOT IN.