--Ej.9 ¿Cuántas ventas hay en total?
SELECT COUNT(id_venta) AS total_ventas FROM 'sql/datos/ventas.csv';

--Ej.10 En una sola consulta: importe total, importe medio, venta mínima y venta máxima. Ponle un nombre claro a cada columna.
SELECT SUM(importe) AS importe_total , AVG(importe) AS importe_medio , MIN(importe) AS venta_min , MAX(importe) AS venta_max FROM 'sql/datos/ventas.csv' ;

--Ej.11 Importe total por cliente, de mayor a menor.
SELECT id_cliente, SUM(importe) AS imp_total_cliente FROM 'sql/datos/ventas.csv' GROUP  BY id_cliente ORDER BY imp_total_cliente DESC;

--Ej.12 Número de ventas y cantidad total por producto.
SELECT id_producto,COUNT(id_venta) AS cant_vent, SUM(cantidad) AS cantidad_producto FROM 'sql/datos/ventas.csv' GROUP BY id_producto ORDER BY id_producto ASC;

--Ej.13 Clientes cuyo importe total supera los 2.000 €.
SELECT id_cliente, SUM(importe) AS imp_total FROM 'sql/datos/ventas.csv' GROUP BY id_cliente HAVING SUM(importe) > 2000 ORDER BY id_cliente;

--Ej.14 Importe total por mes. Necesitarás una función que saque el mes de una fecha: búscala en la documentación de DuckDB.
SELECT date_part('month',fecha) AS mes , SUM(importe) AS imp_total FROM 'sql/datos/ventas.csv' WHERE fecha >= '2026-01-01' and fecha < '2027-01-01'  GROUP BY mes order by mes asc;

--Ej.15 Sobre clientes.csv: número de clientes por país y, en la misma consulta, cuántos tienen la ciudad informada. Fíjate en España y explica en un comentario por qué salen números distintos.
SELECT pais, COUNT(id_cliente) AS total_cliente, COUNT(ciudad) AS total_ciudad FROM 'sql/datos/clientes.csv' GROUP BY pais;
--España sale con una ciudad menos pues al tener un valor de ciudad null o vacío la función COUNT no cuenta ese registro pues solo cuenta valores verdaderos. 
--Si usamos la función COUNT(*) devuelve el valor de la columna anterior es decir "SELECT ciudad, count(*) as cant_ciudad" devuelve la cantidad de ciudades.

--Ej.16 Solo para ventas de abril a junio: importe total por cliente, mostrando únicamente los clientes con más de 2 ventas en ese periodo.
SELECT id_cliente, SUM(importe) AS imp_total, COUNT(id_venta) AS cant_venta FROM 'sql/datos/ventas.csv' WHERE fecha  >= '2026-04-01' AND fecha < '2026-07-01'  GROUP BY id_cliente HAVING COUNT(id_venta) > 2;
