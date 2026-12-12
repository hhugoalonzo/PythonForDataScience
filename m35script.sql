-- SELECT --
SELECT * 
FROM HumanResources.Employee;

-- WHERE = 'Tool designers' --
SELECT *
FROM HumanResources.Employee
WHERE JobTitle = 'Tool Designer';

-- ORDER BY --
SELECT *
FROM HumanResources.Employee
WHERE OrganizationLevel IS NOT NULL
ORDER BY JobTitle DESC;

-- BETWEEN --
SELECT *
FROM HumanResources.Employee
WHERE HireDate BETWEEN '2010-01-01' AND '2010-12-31';