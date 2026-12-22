CREATE DATABASE Entregable04;
GO

USE Entregable04;
GO

--------------------------
--  Create the tables
--------------------------

--------------------------
--  Create the Calendar table
--------------------------
CREATE TABLE Calendar (
    CalendarID INT IDENTITY(1,1) PRIMARY KEY,
    Week VARCHAR(6) NOT NULL,
    Year INT NOT NULL, 
    Month VARCHAR(2) NOT NULL,
    WeekNumber INT NOT NULL,
    CalendarDate DATE
);

--------------------------
--  Create the Category table
--------------------------
CREATE TABLE Category (
    CategoryID INT IDENTITY(1,1) PRIMARY KEY,
    Category VARCHAR(50)
);

--------------------------
--  Create the Product table
--------------------------
CREATE TABLE Product (
    ProductID INT IDENTITY(1,1) PRIMARY KEY,
    Manufacturer VARCHAR(50),
    Brand VARCHAR(50),
    Item VARCHAR(50),
    ItemDescription VARCHAR(255),
    Format VARCHAR(255),
    Attr1 VARCHAR(255),
    Attr2 VARCHAR(255),
    Attr3 VARCHAR(255),
    CategoryID INT NOT NULL,
    CONSTRAINT FK_Product_Category 
        FOREIGN KEY (CategoryID) 
        REFERENCES Category(CategoryID)
);

--------------------------
--  Create the Segment table
--------------------------
CREATE TABLE Segment (
    SegmentID INT IDENTITY(1,1) PRIMARY KEY,
    Segment VARCHAR(255),
    Format VARCHAR(255),
    AttR1 VARCHAR(255),
    AttR2 VARCHAR(255),
    AttR3 VARCHAR(255),
    CategoryID INT NOT NULL,
    CONSTRAINT FK_Segement_Category 
        FOREIGN KEY (CategoryID) 
        REFERENCES Category(CategoryID)
);

--------------------------
--  Create the Fact_Sales table
--------------------------
CREATE TABLE FactSales (
    SalesID INT IDENTITY(1,1) PRIMARY KEY,
    Week VARCHAR(6) NOT NULL,
    ItemCode VARCHAR(50),
    TotalUnitSales DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    TotalValueSales DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    TotalUnitAvgWeelySales DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    Region VARCHAR(255)
);

--------------------------
--  Populate the tables
--------------------------
INSERT INTO Category (CategoryID, Category) VALUES
(1, 'FABRIC TREATMENT and SANIT'),
(2, 'AIR CARE'),
(3, 'LAVAVAJILLAS'),
(4, 'MEGA SUPERFICIES'),
(5, 'LAVATORY CARE & BRC');

--------------------------
--  MAKE SOME QUERIES
--------------------------
SELECT * FROM DIM_CATEGORY;

SELECT * FROM Sales;

SELECT * FROM DIM_PRODUCT;

--------------------------
--  MAKE SOME JOINS
--------------------------

SELECT * FROM DIM_PRODUCT
    INNER JOIN DIM_CATEGORY 
    ON DIM_PRODUCT.CATEGORY = DIM_CATEGORY.ID_CATEGORY;


WITH  table_products AS (
SELECT p.MANUFACTURER, p.BRAND, p.ITEM, c.CATEGORY FROM DIM_PRODUCT p
    INNER JOIN DIM_CATEGORY c
    ON p.CATEGORY = c.ID_CATEGORY
) 
SELECT * FROM Sales s
JOIN table_products tp 
ON s.ITEM_CODE = tp.ITEM;


--------------------------
--  GROUP BY BRAND AND ESTIMATE THE AVERANGE VALUE OF SALES
--------------------------
WITH  table_products AS (
SELECT p.MANUFACTURER, p.BRAND, p.ITEM, c.CATEGORY FROM DIM_PRODUCT p
    INNER JOIN DIM_CATEGORY c
    ON p.CATEGORY = c.ID_CATEGORY
) 
SELECT 
tp.BRAND, 
AVG(s.TOTAL_UNIT_SALES) as PromedioVentasTotalesPorUnidad, 
AVG(s.TOTAL_VALUE_SALES) as PromedioVentasTotalesPorValor,
AVG(s.TOTAL_UNIT_AVG_WEEKLY_SALES) as PromedioVentasTotalesPorSemana
FROM Sales s
JOIN table_products tp 
ON s.ITEM_CODE = tp.ITEM
GROUP BY tp.BRAND
ORDER BY PromedioVentasTotalesPorUnidad ASC;

--------------------------
--  GROUP BY REGION AND ESTIMATE THE AVERANGE VALUE OF SALES
--------------------------
WITH  table_products AS (
SELECT p.MANUFACTURER, p.BRAND, p.ITEM, c.CATEGORY FROM DIM_PRODUCT p
    INNER JOIN DIM_CATEGORY c
    ON p.CATEGORY = c.ID_CATEGORY
) 
SELECT 
S.REGION, 
AVG(s.TOTAL_UNIT_SALES) as PromedioVentasTotalesPorUnidad, 
AVG(s.TOTAL_VALUE_SALES) as PromedioVentasTotalesPorValor,
AVG(s.TOTAL_UNIT_AVG_WEEKLY_SALES) as PromedioVentasTotalesPorSemana
FROM Sales s
JOIN table_products tp 
ON s.ITEM_CODE = tp.ITEM
GROUP BY s.REGION
ORDER BY PromedioVentasTotalesPorUnidad ASC;