--Ej.9 ¿Cuántas ventas hay en total?
SELECT SUM(cantidad) AS cantidad FROM 'sql/datos/ventas.csv';

--Ej.10 En una sola consulta: importe total, importe medio, venta mínima y venta máxima. Ponle un nombre claro a cada columna.
SELECT SUM(importe) AS importe_total , AVG(importe) AS importe_medio , MIN(importe) AS venta_min , MAX(importe) AS venta_max FROM 'sql/datos/ventas.csv' ;

--Ej.11 Importe total por cliente, de mayor a menor.
SELECT id_cliente, SUM(importe) AS imp_total_cliente FROM 'sql/datos/ventas.csv' GROUP  BY id_cliente ORDER BY imp_total_cliente DESC;

--Ej.12 Número de ventas y cantidad total por producto.
SELECT id_producto,COUNT(id_venta) AS cant_vent, SUM(cantidad) AS cantidad_producto FROM 'sql/datos/ventas.csv' GROUP BY id_producto ORDER BY id_producto ASC;

--Ej.13 Clientes cuyo importe total supera los 2.000 €.
SELECT id_cliente, sum(importe) AS imp_total FROM 'sql/datos/ventas.csv' GROUP BY id_cliente HAVING imp_total > 2000 ORDER BY id_cliente;

--Ej.14 Importe total por mes. Necesitarás una función que saque el mes de una fecha: búscala en la documentación de DuckDB.
SELECT date_part('month',fecha) AS mes , SUM(importe) AS imp_total FROM 'sql/datos/ventas.csv' GROUP BY mes;

--Ej.15 Sobre clientes.csv: número de clientes por país y, en la misma consulta, cuántos tienen la ciudad informada. Fíjate en España y explica en un comentario por qué salen números distintos.
SELECT pais, count(id_cliente) AS cant_cliente FROM 'sql/datos/clientes.csv' WHERE ciudad IS NOT NULL GROUP BY pais;
--España sale con una ciudad menos pues al tener un valor de ciudad null o vacío el where no cuenta ese registro.

--Ej.16 Solo para ventas de abril a junio: importe total por cliente, mostrando únicamente los clientes con más de 2 ventas en ese periodo.
SELECT id_cliente, sum(importe) AS imp_total, count(id_venta) AS cant_venta FROM 'sql/datos/ventas.csv' WHERE date_part('month',fecha) >= '04' AND date_part('month',fecha) <= '06'  GROUP BY id_cliente HAVING cant_venta > 2;