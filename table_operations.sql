UPDATE Employees
SET Name = 'Manuel', LastMotherName = 'Mijares'
WHERE IdEmployee = 2;
/*
INSERT INTO Employees
VALUES (2, 'Manuelito', 'Mijares', null,'2020-01-15');
*/
/**
INSERT INTO Employees
VALUES (3, 'Soraya', 'Montenegro', 'De la Vega',GetDate());

**/

SELECT * FROM  Employees;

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