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


## Errores cometidos.
- No colocar '' para las fechas al hacer el WHERE.
- sum(importe) está después del FROM. Las columnas y cálculos que quieres mostrar van entre SELECT y FROM. El orden de las cláusulas es obligatorio.
as(imp) no lleva paréntesis. Un alias se escribe AS nombre.
SELECT * junto con una agregación por id_venta funciona en DuckDB, pero es una mala costumbre. Lo veremos con GROUP BY.
- Usar la condición = NULL no arroja datos pues NULL no es un valor si no una condición de ausencia de valor.

## Preguntas a realizar antes de escribir una consulta más compleja:
- ¿cada fila de la tabla ya es lo que quiero ver, o tengo que juntar varias?