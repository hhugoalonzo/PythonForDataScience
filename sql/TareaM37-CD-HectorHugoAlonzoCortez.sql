-- ============================================
--  Ejercicio 01
-- ============================================

SELECT FirstName, LastName, he.JobTitle 
FROM Person.Person 
INNER JOIN HumanResources.Employee he
ON Person.Person.BusinessEntityID = he.BusinessEntityID;

-- ============================================
--  Ejercicio 02
-- ============================================

SELECT CustomerID, pp.FirstName, pp.LastName
FROM  Sales.Customer 
LEFT JOIN Person.Person pp
ON  PersonID = pp.BusinessEntityID;

-- ============================================
--  Ejercicio 03
-- ============================================

SELECT Sales.SalesOrderHeader.SalesOrderID, Sales.Customer.CustomerID
FROM Sales.SalesOrderHeader 
RIGHT JOIN Sales.Customer 
ON Sales.SalesOrderHeader.CustomerID = Sales.Customer.CustomerID;

-- ============================================
--  Ejercicio 04
-- ============================================

SELECT Production.Product.Name, Production.ProductReview.Comments
FROM Production.Product 
FULL OUTER JOIN Production.ProductReview
ON Production.Product.ProductID = Production.ProductReview.ProductID;

-- ============================================
--  Ejercicio 05
-- ============================================

SELECT Production.Product.Name, Production.ProductCategory.Name as CategoryName
FROM Production.Product 
CROSS JOIN Production.ProductCategory;


-- ============================================
--  Ejercicio 06
-- ============================================

SELECT Name FROM Production.Product
UNION
SELECT Name FROM Production.ProductModel;

SELECT Name FROM Production.Product
UNION ALL
SELECT Name FROM Production.ProductModel;

-- ============================================
--  Ejercicio 07
-- ============================================

SELECT he.BusinessEntityID, COALESCE(he.JobTitle, 'Not Job') AS JobTitle, 
CASE 
    WHEN he.JobTitle LIKE '%Manager%'  THEN 'Manager'
    ELSE 'Not Manager'
END AS JobCategory
FROM HumanResources.Employee he;

-- ============================================
--  Ejercicio 07
-- ============================================

SELECT BusinessEntityID, SalesQuota, 
ISNULL(CAST(SalesQuota AS VARCHAR(20)), 'NO QUOTA') AS SalesQuota
FROM Sales.SalesPerson;