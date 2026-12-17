# Operaciones sobre una tabla 

- [Operaciones sobre una tabla](#operaciones-sobre-una-tabla)
- [Join](#join)
    - [Ejemplos prácticos](#ejemplos-prácticos)


# Join

Se produce cuando dos mas tablas se juntan en una consulta SQL utilizando un campo en comun entre ellas.

- Inner Join: Cuando necesitas solo las filas que tienen coincidencias en ambas tablas.
- Left Join: Cuando necesitas todas las filas de la tabla izquierda y las filas coincidentes de la tabla derecha.
- Right Join: Cuando necesitas todas las filas de la tabla derecha y las filas coincidentes de la tabla izquierda.
- Full Outer Join: Cuando necesitas todas las filas de ambas tablas, independientemente de si hay coincidencias.
- Cross Join: Cuando necesitas el producto cartesiano de las dos tablas.

![Ejemplo](join.png)

### Ejemplos prácticos 

Inner Join

Vamos a obtener una lista de ventas y los nombres de los productos correspondientes. Solo queremos las ventas que tienen productos asociados.

```SQL
SELECT 

    SalesOrderDetail.SalesOrderID, 

    SalesOrderDetail.ProductID, 

    Product.Name

FROM 

    Sales.SalesOrderDetail

INNER JOIN 

    Production.Product 

ON 

    SalesOrderDetail.ProductID = Product.ProductID;
```

Este INNER JOIN devuelve solo las filas donde hay coincidencias en ambas tablas.

Left Join

Ahora, queremos obtener todas las ventas y, si están disponibles, los nombres de los productos. Si no hay un producto asociado, aún queremos ver la venta.

```SQL
SELECT 

    SalesOrderDetail.SalesOrderID, 

    SalesOrderDetail.ProductID, 

    Product.Name

FROM 

    Sales.SalesOrderDetail

LEFT JOIN 

    Production.Product 

ON 

    SalesOrderDetail.ProductID = Product.ProductID;
```
El LEFT JOIN devuelve todas las filas de la tabla SalesOrderDetail y las filas coincidentes de la tabla Product. Las filas de SalesOrderDetail que no tienen coincidencias en Product mostrarán NULL en las columnas de Product.

Right Join

Si queremos ver todos los productos y, si están disponibles, las ventas asociadas, usamos un RIGHT JOIN.

```SQL
SELECT 

    SalesOrderDetail.SalesOrderID, 

    SalesOrderDetail.ProductID, 

    Product.Name

FROM 

    Sales.SalesOrderDetail

RIGHT JOIN 

    Production.Product 

ON 

    SalesOrderDetail.ProductID = Product.ProductID;
```

El RIGHT JOIN devuelve todas las filas de la tabla Product y las filas coincidentes de la tabla SalesOrderDetail. Las filas de Product que no tienen coincidencias en SalesOrderDetail mostrarán NULL en las columnas de SalesOrderDetail.

Full Outer Join

Para obtener todas las ventas y todos los productos, independientemente de si hay coincidencias entre ellos, usamos un FULL OUTER JOIN.

```SQL
SELECT 

    SalesOrderDetail.SalesOrderID, 

    SalesOrderDetail.ProductID, 

    Product.Name

FROM 

    Sales.SalesOrderDetail

FULL OUTER JOIN 

    Production.Product 

ON 

    SalesOrderDetail.ProductID = Product.ProductID;
```
El FULL OUTER JOIN devuelve todas las filas cuando hay una coincidencia en una de las tablas. Las filas sin coincidencia en la otra tabla mostrarán NULL.

Cross Join

Finalmente, si necesitamos el producto cartesiano de las dos tablas, podemos usar un CROSS JOIN. Esto devuelve todas las combinaciones posibles de las filas de las dos tablas.

```SQL
SELECT 

    SalesOrderDetail.SalesOrderID, 

    Product.Name

FROM 

    Sales.SalesOrderDetail

CROSS JOIN 

    Production.Product;
```
El CROSS JOIN devuelve todas las combinaciones posibles de filas en las tablas SalesOrderDetail y Product.