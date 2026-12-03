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
- Se puede usar en el ORDER BY las condiciones 'Desc' o 'Asc' separadas por ,. 

### Errores cometidos.
- Para comparar y filtrar valores de tipo no numéricos en las cláusulas, se debe usar 'Valor'.
- Las columnas agregadas y cálculos que se quieren mostrar se deben declarar entre las cláusulas SELECT y FROM. Cuando se declara un alias no se usa mayusculas por ejemplo AS campo_agregado.
- Cuando exista un valor desconocido o NULL, la cláusula WHERE no lo tendrá en cuenta pues WHERE devuelve solo valores verdaderos.

### Preguntas a realizar antes de escribir una consulta más compleja:
- ¿cada fila de la tabla ya es lo que quiero ver, o tengo que juntar varias?

## Agregaciones

### Conceptos:

- Funciones de agregación: COUNT, SUM, AVG, MAX Y MIN toman muchas filas y devuelven un solo valor.
- Toda columna de SELECT que no esté dentro de una función de agregación tiene que estar en el GROUP BY.
- WHERE y HAVING filtran en momentos distintos:
    *WHERE  filtra las filas antes de agregar ejemplo para seleccionar un rango de fecha.
    *HAVING filtra grupos después de agregar ejemplo para filtrar importes superiores a..
- El orden de las cláusulas es obligatorio:  SELECT ... FROM ... WHERE ... GROUP BY ... HAVING ... ORDER BY ... LIMIT ...;

## Joins

- INNER JOIN devuelve solo las filas en que las claves coinciden entre dos tablas.
- LEFT JOIN devuelve todos los registros de la primera tabla y los registros de la segunda donde coinciden la calve el resto le asigna NULL por defecto.

### Estructura

SELECT a.columna, b.columna
FROM tabla_a AS a
INNER JOIN tabla_b AS b
  ON a.clave = b.clave;

- Normas a seguir:
  - Se pone siempre como alias letras como (v,c,p) y se escriben las columnas con el prefijo definido ejemplo c.ciudad. 
  - Una buena práctica es apuntar en un comentario las líneas esperadas en un JOIN.