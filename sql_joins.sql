-- ============================================
-- 1. CREAR LAS TABLAS
-- ============================================
CREATE TABLE clientes (
    id      INT PRIMARY KEY,
    nombre  VARCHAR(50) NOT NULL
);

CREATE TABLE pedidos (
    id          INT PRIMARY KEY,
    cliente_id  INT NOT NULL,
    producto    VARCHAR(50) NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES clientes(id)
);

-- ============================================
-- 3. INSERTAR DATOS
-- ============================================
INSERT INTO clientes (id, nombre) VALUES
(1, 'Ana'),
(2, 'Luis'),
(3, 'Marta');

INSERT INTO pedidos (id, cliente_id, producto) VALUES
(1, 1, 'Libro'),
(2, 1, 'Cuaderno'),
(3, 2, 'Lápiz');

-- ============================================
-- 4. CONSULTA CON INNER JOIN
-- ============================================
SELECT c.nombre, p.producto
FROM clientes c
INNER JOIN pedidos p
    ON c.id = p.cliente_id;

-- ============================================
--  VERSION EXPLICITA
-- ============================================

SELECT
 SalesOrderDetail.SalesOrderID,
 SalesOrderDetail.ProductID,
 Product.Name 
FROM
 Sales.SalesOrderDetail
INNER JOIN 
 Production.Product
ON
 Sales.SalesOrderDetail.ProductID = Production.Product.ProductID;

 -- ============================================
--  VERSION IMPLICITA
-- ============================================

SELECT
 SalesOrderDetail.SalesOrderID,
 SalesOrderDetail.ProductID,
 Product.Name 
FROM
 Sales.SalesOrderDetail,
 Production.Product
WHERE
 Sales.SalesOrderDetail.ProductID = Production.Product.ProductID;

 -- LEFT JOIN
SELECT c.nombre, p.producto
FROM clientes c
LEFT JOIN pedidos p ON c.id = p.cliente_id;

-- RIGHT JOIN
SELECT c.nombre, p.producto
FROM clientes c
RIGHT JOIN pedidos p ON c.id = p.cliente_id;

-- FULL JOIN (PostgreSQL / SQL Server / Oracle)
SELECT c.nombre, p.producto
FROM clientes c
FULL OUTER JOIN pedidos p ON c.id = p.cliente_id;


-- ============================================
--  LEFT JOIN
-- ============================================

SELECT 
    sod.SalesOrderID, 
    p.ProductID, 
    p.Name AS ProductName, 
    sod.OrderQty, 
    sod.UnitPrice
FROM 
    Sales.SalesOrderDetail sod
LEFT JOIN 
    Production.Product p 
ON 
    sod.ProductID = p.ProductID;

-- ============================================
--  RIGHT JOIN
-- ============================================

SELECT 
    sod.SalesOrderID, 
    p.ProductID, 
    p.Name AS ProductName, 
    sod.OrderQty, 
    sod.UnitPrice
FROM 
    Sales.SalesOrderDetail sod
RIGHT JOIN 
    Production.Product p 
ON 
    sod.ProductID = p.ProductID;

-- ============================================
--  FULL JOIN
-- ============================================

SELECT 
    sod.SalesOrderID, 
    p.ProductID, 
    p.Name AS ProductName, 
    sod.OrderQty, 
    sod.UnitPrice
FROM 
    Sales.SalesOrderDetail sod
FULL OUTER JOIN 
    Production.Product p 
ON 
    sod.ProductID = p.ProductID;


-- ============================================
--  CROSS JOIN
-- ============================================
SELECT c.nombre AS cliente, p.producto AS producto
FROM clientes c
CROSS JOIN pedidos p;

SELECT 
    e.BusinessEntityID, 
    e.JobTitle, 
    d.DepartmentID, 
    d.Name AS DepartmentName
FROM 
    HumanResources.Employee e
CROSS JOIN 
    HumanResources.Department d;


-- ============================================
--  UNION 
-- ============================================

SELECT Name
FROM Production.Product
UNION
SELECT Name
FROM Production.ProductModel;


-- ============================================
--  UNION ALL
-- ============================================

SELECT Name
FROM Production.Product
UNION ALL
SELECT Name
FROM Production.ProductModel;

