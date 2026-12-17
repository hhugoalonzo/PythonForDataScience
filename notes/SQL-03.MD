# Expresiones condicionales 
- [Expresiones condicionales](#expresiones-condicionales)
  - [CASE](#case)
  - [COALESCE](#coalesce)
  - [ISNULL](#isnull)

## CASE

Es  la herramienta que se utiliza para implementar logica condicional.Evalua condiciones en orden y devuelve un valor especifico en el momento enq eu se cumple la primera condicion verdadera.

Queremos clasificar los productos según su precio:

```SQL
SELECT 
    Name,
    ListPrice,
    CASE 
        WHEN ListPrice > 100 THEN 'Caro'
        WHEN ListPrice BETWEEN 50 AND 100 THEN 'Moderado'
        ELSE 'Barato'
    END AS CategoriaPrecio
FROM 
    Production.Product;
```

## COALESCE

Es una funcion que recibe una lista de argumentos y devuelve el primer valor que no sea NULL, si todo los valores son NULL retorna NULL.

Queremos mostrar el nombre del producto y su descripción, y si la descripción está NULL, mostrar 'No disponible':

```SQL
SELECT 
    p.Name, 
    COALESCE(pd.Description, 'No disponible') AS Descripcion
FROM 
    Production.Product p
LEFT JOIN 
    Production.ProductModelProductDescriptionCulture pdpc 
ON 
    p.ProductModelID = pdpc.ProductModelID
LEFT JOIN 
    Production.ProductDescription pd 
ON 
    pdpc.ProductDescriptionID = pd.ProductDescriptionID;
```


## ISNULL

Es una funcion que sirve para remplazar valores NULL con un valor alternativo que sea definido, su logica es simple evalua la expresion y si es NULL retorna el valor de remplazo.

Queremos mostrar el nombre del producto y su cantidad en stock, y si la cantidad está NULL, mostrar 0:

```sql
SELECT
    p.Name, 
    ISNULL(i.Quantity, 0) AS CantidadEnStock
FROM 
    Production.Product p
LEFT JOIN 
    Production.ProductInventory i
ON 
    p.ProductID = i.ProductID;
```
