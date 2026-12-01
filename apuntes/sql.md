# Apuntes SQL:

## Tablas relacionales:

- Las tablas relacionales son parecidas a la tabla activa de un ADSO en BW.
- Cada fila que aparece en la tabla es un registro.
- Las columnas son como infoobjetos.
- SELECT … FROM se usa para mirar el contenido (Como SE16 en BW).
- WHERE se usa para filtrar.
- ORDER BY Ordena el listado.
- Para comparar ( =,<,>,etc..) valores que no son numéricos se encierran en ''.
- Se usa limit para limitar la cantidad de registros que se quiere mostrar.
- Se puede usar en el GROUP BY las condiciones 'Desc' o 'Asc' separadas por ,. 

### Errores cometidos.
- No colocar '' para las fechas al hacer el WHERE.
- sum(importe) está después del FROM. Las columnas y cálculos que quieres mostrar van entre SELECT y FROM. El orden de las cláusulas es obligatorio.
as(imp) no lleva paréntesis. Un alias se escribe AS nombre.
SELECT * junto con una agregación por id_venta funciona en DuckDB, pero es una mala costumbre. Lo veremos con GROUP BY.
- Usar la condición = NULL no arroja datos pues no devuelve ni verdadero ni falso, da desconocido y el where solo deja pasar las filas que se cumple el verdadero.

### Preguntas a realizar antes de escribir una consulta más compleja:
- ¿cada fila de la tabla ya es lo que quiero ver, o tengo que juntar varias?

## Agregaciones

### Conceptos:

- Funciones de agregación: COUNT, SUM, AVG, MAX Y MIN toman muchas filas y devuelven un solo valor.
- Toda columna de SELECT que no esté dentro de una función de agregación tiene que estar en el GROUP BY.
- WHERE y HAVING filtran en momentos distintos:
    *WHERE  filtra las filas antes de agregar ejemplo para seleccionar un rango de fecha.
    *HAVING filtra grupos después de agregar ejemplo para filtrar importes superiores a..
- El orden de las consultas es obligatorio:  SELECT ... FROM ... WHERE ... GROUP BY ... HAVING ... ORDER BY ... LIMIT ...;

