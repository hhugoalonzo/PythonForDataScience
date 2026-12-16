-- order by --
SELECT *
FROM HumanResources.Employee
WHERE OrganizationLevel IS NOT NULL
ORDER BY JobTitle DESC;


-- not null --
SELECT *
FROM HumanResources.Employee
WHERE OrganizationLevel IS NOT NULL;

-- null --
SELECT *
FROM HumanResources.Employee
WHERE OrganizationLevel IS NULL;

-- in --
SELECT *
FROM HumanResources.Employee
WHERE NationalIDNumber IN ('295847284', '245797967', '509647174');

-- or --
SELECT *
FROM HumanResources.Employee
WHERE NationalIDNumber = '295847284'
OR NationalIDNumber = '245797967'
OR NationalIDNumber = '509647174';

-- FILTER BY HIREDATE --
SELECT *
FROM HumanResources.Employee
WHERE HireDate BETWEEN '2010-01-01' AND '2010-12-31';

-- %designers --
SELECT *
FROM HumanResources.Employee
WHERE JobTitle LIKE '%Designer';

-- Tool designers --
SELECT *
FROM HumanResources.Employee
WHERE JobTitle = 'Tool Designer';


SELECT * 
FROM HumanResources.Employee;

-- This is a comment --
/* this is another comment */
SELECT count(*) AS TotalEmployees
FROM HumanResources.Employee;

