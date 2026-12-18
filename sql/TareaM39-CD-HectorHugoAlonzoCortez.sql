-- ============================================
--  Ejercicio 01
-- ============================================
SELECT   p.Name,
         p.ProductID
FROM     Production.Product AS p
WHERE    p.ProductID IN (SELECT sod.ProductID
                         FROM   Sales.SalesOrderDetail AS sod)
ORDER BY p.Name ASC;

-- ============================================
--  Ejercicio 02
-- ============================================
SELECT   hre.BusinessEntityID,
         p.FirstName + ' ' + p.LastName AS [NombreEmpleado],
         hrd.Name AS Department
FROM     HumanResources.Employee AS hre
         INNER JOIN
         Person.Person AS p
         ON hre.BusinessEntityID = p.BusinessEntityID
         INNER JOIN
         HumanResources.EmployeeDepartmentHistory AS edh
         ON hre.BusinessEntityID = edh.BusinessEntityID
         INNER JOIN
         HumanResources.Department AS hrd
         ON edh.DepartmentID = hrd.DepartmentID
WHERE    edh.EndDate IS NULL
ORDER BY hre.BusinessEntityID ASC;

-- ============================================
--  Ejercicio 03
-- ============================================
WITH     DepartamentoActual
AS       (SELECT edh.BusinessEntityID,
                 edh.DepartmentID
          FROM   HumanResources.EmployeeDepartmentHistory AS edh
          WHERE  edh.EndDate IS NULL)
SELECT   e.BusinessEntityID,
         p.FirstName + ' ' + p.LastName AS [Nombre del Empleado],
         d.Name AS [Nombre del Departamento]
FROM     HumanResources.Employee AS e
         INNER JOIN
         Person.Person AS p
         ON e.BusinessEntityID = p.BusinessEntityID
         INNER JOIN
         DepartamentoActual AS da
         ON e.BusinessEntityID = da.BusinessEntityID
         INNER JOIN
         HumanResources.Department AS d
         ON da.DepartmentID = d.DepartmentID
ORDER BY e.BusinessEntityID;

-- ============================================
--  Ejercicio 04
-- ============================================
CREATE TABLE #ProductosOrdenados (
    ProductID INT           NOT NULL,
    Name      NVARCHAR (50) NOT NULL
);

CREATE TABLE ##ProductosOrdenadosGlobal (
    ProductID INT           NOT NULL,
    Name      NVARCHAR (50) NOT NULL
);

INSERT INTO #ProductosOrdenados (
    ProductID,
    Name
)
SELECT p.ProductID,
       p.Name
FROM   Production.Product AS p
WHERE  p.ProductID IN (SELECT DISTINCT sod.ProductID
                       FROM   Sales.SalesOrderDetail AS sod);

INSERT INTO ##ProductosOrdenadosGlobal (
    ProductID,
    Name
)
SELECT ProductID,
       Name
FROM   #ProductosOrdenados;

SELECT   ProductID,
         Name
FROM     #ProductosOrdenados
ORDER BY Name ASC;

SELECT   ProductID,
         Name
FROM     ##ProductosOrdenadosGlobal
ORDER BY Name ASC;

-- ============================================
--  Ejercicio 05
-- ============================================
SELECT   SalesOrderID AS [Número de Orden],
         PurchaseOrderNumber AS [Número de Compra]
FROM     Sales.SalesOrderHeader
WHERE    YEAR(OrderDate) = 2011
ORDER BY SalesOrderID ASC;

-- ============================================
--  Ejercicio 06
-- ============================================
SELECT   SUBSTRING(CAST (SalesOrderID AS VARCHAR (20)), 3, LEN(CAST (SalesOrderID AS VARCHAR (20)))) AS NewSalesOrderNumber,
         SUBSTRING(PurchaseOrderNumber, 3, LEN(PurchaseOrderNumber)) AS NewPurchaseOrderNumber
FROM     Sales.SalesOrderHeader
ORDER BY SalesOrderID ASC;