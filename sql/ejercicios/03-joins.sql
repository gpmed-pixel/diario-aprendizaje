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
SELECT b.nombre AS nombre_cliente, count(a.id_venta) AS total_ventas
FROM 'sql/datos/clientes.csv' AS b
LEFT JOIN 'sql/datos/ventas.csv' AS a
ON b.id_cliente =  a.id_cliente
GROUP BY b.nombre
HAVING count(a.id_venta)<1;

--22. Importe total por ciudad. Antes de ejecutar, escribe qué crees que pasará con el cliente que no tiene ciudad. Después, comprueba si acertaste. Saldrá la ciudad como null
SELECT a.ciudad, sum(b.importe) AS importe_total
FROM 'sql/datos/clientes.csv' AS a
INNER JOIN 'sql/datos/ventas.csv' AS b
ON a.id_cliente = b.id_cliente
GROUP BY a.ciudad
ORDER BY sum(b.importe) DESC;

--23. ¿Hay algún producto que no se haya vendido nunca? Escribe tu predicción antes de ejecutar. Si sale 0 filas, explica en el comentario por qué ese resultado también es válido.
-- Se han vendido todos los productos mirando a simple vista en la tabla ventas. Al hacer el join y filtrar por la cantidad de ventas menor a 1 no devuelve un resultado verdadero por lo que la consulta es válida al no encontrar un producto que no se haya vendido al menos una vez
SELECT a.descripcion AS producto,sum(b.cantidad) AS cantidad_producto
FROM 'sql/datos/productos.csv' AS a
LEFT JOIN 'sql/datos/ventas.csv' AS b
ON a.id_producto = b.id_producto
GROUP BY a.descripcion
HAVING sum(b.cantidad) < 1
ORDER BY a.descripcion;

