UPDATE Employees
SET
	Name = 'Manuel',
	LastMotherName = 'Mijares'
WHERE
	IdEmployee = 2;

/*
INSERT INTO Employees
VALUES (2, 'Manuelito', 'Mijares', null,'2020-01-15');
*/
/**
INSERT INTO Employees
VALUES (3, 'Soraya', 'Montenegro', 'De la Vega',GetDate());

**/
SELECT
	*
FROM
	Employees;

/**UPDATE Employees
SET Name = 'Hector Hugo'
WHERE IdEmployee = 1;
**/
/** Insert a new record 

INSERT INTO Employees(IdEmployee, Name, LastFatherName, LastMotherName,	HireDate)
VALUES (1, 'Juan', 'Pérez', 'Alonzo','2020-01-15');
**/
/** Create table
CREATE TABLE Employees (
IdEmployee INT NOT NULL, 
Name VARCHAR(255),
LastFatherName VARCHAR(255),
LastMotherName VARCHAR(255),
HireDate DATE 
);
**/
--DROP TABLE IF EXISTS Employees; --
Select
	ProductID,
	SUM(LineTotal) AS TotalSales
from
	Sales.SalesOrderDetail
Group By
	ProductID;

SELECT
	s.CustomerID,
	p.FirstName,
	p.LastName,
	SUM(TotalDue) AS TOTAL
FROM
	[Sales].[SalesOrderHeader] s
	INNER JOIN Sales.Customer c ON s.CustomerID = c.CustomerID
	INNER JOIN Person.Person p ON c.PersonID = p.BusinessEntityID
WHERE
	s.OnlineOrderFlag = 1
GROUP BY
	s.CustomerID,
	p.FirstName,
	p.LastName
HAVING
	SUM(TotalDue) >= 10000.00
ORDER BY
	4 DESC;

SELECT
	s.CustomerID,
	p.FirstName,
	p.LastName,
	s.TotalDue,
	SUM(TotalDue) OVER (
		PARTITION BY
			s.CustomerID,
			p.FirstName,
			p.LastName
	) AS TOTAL
FROM
	[Sales].[SalesOrderHeader] s
	INNER JOIN Sales.Customer c ON s.CustomerID = c.CustomerID
	INNER JOIN Person.Person p ON c.PersonID = p.BusinessEntityID
GROUP BY
	s.CustomerID,
	p.FirstName,
	p.LastName,
	s.TotalDue
ORDER BY
	5 DESC;

SELECT
	p.FirstName,
	p.LastName,
	sp.CommissionPct,
	ROW_NUMBER() OVER (
		ORDER BY
			sp.CommissionPct DESC
	) as NumRowNumber,
	RANK() OVER (
		ORDER BY
			sp.CommissionPct DESC
	) as NumRank,
	DENSE_RANK() OVER (
		ORDER BY
			sp.CommissionPct DESC
	) as NumDenseRank
FROM
	Sales.SalesPerson sp
	INNER JOIN Person.Person p ON sp.BusinessEntityID = p.BusinessEntityID
ORDER BY
	sp.CommissionPct DESC

-------------------------
-- SUBQUERY WITH SELECT
-------------------------
SELECT	p.Name,
		(SELECT	SUM(OrderQty)
		FROM	Sales.SalesOrderDetail AS sod
		WHERE	sod.ProductID = p.ProductID) AS TotalSold
FROM	Production.Product AS p;


-------------------------
-- SUBQUERY WITH WHERE
-------------------------
SELECT	Name,
		ListPrice
FROM	Production.Product
WHERE	ListPrice > (SELECT	avg(ListPrice)
					FROM	Production.Product);

-------------------------
-- SUBQUERY WITH FROM
-------------------------
SELECT	p.Name,
		totals.TotalSold
FROM	Production.Product AS p
		JOIN
		(SELECT		ProductID,
					sum(OrderQty) AS TotalSold
		FROM		Sales.SalesOrderDetail
		GROUP BY	ProductID) AS totals
		ON p.ProductID = totals.ProductID;

-------------------------
-- CORRELATED SUBQUERY
-------------------------

SELECT	p.Name,
		p.ListPrice,
		p.ProductSubcategoryID
FROM	Production.Product AS p
WHERE	p.ListPrice > (SELECT	AVG(p2.ListPrice)
						FROM		Production.Product AS p2
						WHERE		p2.ProductSubcategoryID = p.ProductSubcategoryID);

-------------------------
-- DERIVED TABLE
-------------------------
SELECT	p.Name,
		totals.TotalSold
FROM	Production.Product AS p
		INNER JOIN
		(SELECT		ProductID,
					SUM(OrderQty) AS TotalSold
		FROM		Sales.SalesOrderDetail
		GROUP BY	ProductID) AS totals
		ON p.ProductID = totals.ProductID;

-- Definimos el CTE para calcular el precio promedio por categoría
WITH	CategoryAvgPrice
AS		(SELECT		ProductSubcategoryID,
					AVG(ListPrice) AS AvgPrice
		FROM		Production.Product
		GROUP BY	ProductSubcategoryID)
SELECT	-- Utilizamos el CTE en la consulta principal
		p.Name,
		p.ListPrice,
		cte.AvgPrice
FROM	Production.Product AS p
		INNER JOIN
		CategoryAvgPrice AS cte
		ON p.ProductSubcategoryID = cte.ProductSubcategoryID
WHERE	p.ListPrice > cte.AvgPrice;