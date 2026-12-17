-- ============================================
--  Ejercicio 01
-- ============================================

SELECT ProductID, Sum(OrderQty) AS TotalQuantity, Sum(LineTotal) AS TotalSales
FROM Sales.SalesOrderDetail
GROUP BY ProductID;

-- ============================================
--  Ejercicio 02
-- ============================================

SELECT ProductID, Sum(OrderQty) AS TotalQuantity
FROM Sales.SalesOrderDetail
GROUP BY ProductID
HAVING Sum(OrderQty) > 50;

-- ============================================
--  Ejercicio 03
-- ============================================

SELECT s.SalesOrderID, s.ProductID, s.LineTotal,
SUM(s.LineTotal) OVER(PARTITION BY s.SalesOrderID) AS TotalOrderValue 
FROM Sales.SalesOrderDetail s;

-- ============================================
--  Ejercicio 04
-- ============================================

SELECT SalesOrderID, SalesOrderDetailID, ProductID, LineTotal, 
 ROW_NUMBER() OVER(ORDER BY SalesOrderDetailID ASC) as RowNum
FROM Sales.SalesOrderDetail;

-- ============================================
--  Ejercicio 05
-- ============================================

SELECT SalesOrderID, ProductID, LineTotal, 
 RANK() OVER(ORDER BY LineTotal DESC) as Rank
FROM Sales.SalesOrderDetail;

-- ============================================
--  Ejercicio 06
-- ============================================

SELECT SalesOrderID, ProductID, LineTotal, 
 DENSE_RANK() OVER(ORDER BY LineTotal DESC) as DenseRank
FROM Sales.SalesOrderDetail;

-- ============================================
--  Ejercicio 07
-- ============================================

SELECT ProductID, SUM(LineTotal) AS TotalSales
FROM Sales.SalesOrderDetail
GROUP BY ProductID
HAVING SUM(LineTotal) > 5000
ORDER BY TotalSales DESC;

