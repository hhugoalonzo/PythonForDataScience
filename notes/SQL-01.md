# Introduccion a SQL

- [Introduccion a SQL](#introduccion-a-sql)
- [**CRUD Basico**](#crud-basico)
    - [Ejemplos prácticos](#ejemplos-prácticos)
  - [Ejemplos prácticos](#ejemplos-prácticos-1)


Para crear una tabla dentro de una base de datos el comando es el siguiente: 

``` SQL
	CREATE TABLE Employees (
		IdEmployee INT NOT NULL, 
		Name VARCHAR(255),
		LastFatherName VARCHAR(255),
		LastMotherName VARCHAR(255),
		HireDate DATE 
	);
```

Tambien se puede hacer de manera grafica en MS SQL Server Management Studio


# **CRUD Basico** 

CREATE TABLE : Este comando se utiliza para crear una nueva tabla en la base de datos. La sintaxis básica es:

```SQL
CREATE TABLE nombre_de_tabla (`

    `columna1 tipo_de_dato,`

    `columna2 tipo_de_dato,`

    `...`

`);
```


INSERT : Se utiliza para insertar nuevos registros en una tabla existente. La sintaxis es:

```SQL
NSERT INTO nombre_de_tabla (columna1, columna2, ...)

VALUES (valor1, valor2, ...);
```

UPDATE : Este comando se utiliza para actualizar registros existentes en una tabla. La sintaxis básica es:

```SQL
UPDATE nombre_de_tabla

SET columna1 = nuevo_valor1, columna2 = nuevo_valor2

WHERE condición;
```


### Ejemplos prácticos 

Vamos a crear una tabla llamada Empleado con columnas para el ID del empleado, nombre, apellido y fecha de contratación:

```SQL
CREATE TABLE Empleado (

    EmpleadoID INT PRIMARY KEY,

    Nombre NVARCHAR(50),

    Apellido NVARCHAR(50),

    FechaContratacion DATE

);
```

Para visualizar la tabla:

```SQL
SELECT * FROM Empleado;
```

Después de crear la tabla, puedes insertar datos en ellas utilizando el comando INSERT:

```SQL
INSERT INTO Empleado (EmpleadoID, Nombre, Apellido, FechaContratacion)

VALUES (1, 'Juan', 'Pérez', '2020-01-15');
```

Para actualizar datos existentes en una tabla, utilizamos el comando UPDATE:

```SQL
UPDATE Empleado

SET Nombre = 'Juan Carlos'

WHERE EmpleadoID = 1;
```

DROP TABLE : Este comando elimina tanto la estructura de la tabla como todos los datos almacenados en ella. Es decir, al ejecutar DROP TABLE nombre_de_la_tabla , se borra completamente la tabla especificada y todos sus registros. Esta opción es la más radical, ya que requiere recrear la tabla desde cero si se desea recuperarla posteriormente.

```SQL
DROP TABLE table_name; 
```

DELETE : El comando DELETE se utiliza para borrar registros de una tabla sin eliminar la estructura de la tabla en sí misma. Puede ser usado con o sin una cláusula WHERE para especificar qué registros deben ser eliminados. Por ejemplo, DELETE FROM nombre_de_la_tabla eliminará todos los registros de la tabla, mientras que DELETE FROM nombre_de_la_tabla WHERE condicion eliminará solo los registros que cumplan con la condición especificada.

```sql
DELETE FROM table_name [WHERE] condition;
```

TRUNCATE TABLE : Este comando elimina todos los registros de una tabla, pero conserva su estructura. Al igual que DELETE, puede ser utilizado sin una cláusula WHERE. TRUNCATE TABLE es más rápido que DELETE, ya que no registra la información de los registros borrados en el log de transacciones. Sin embargo, no puede ser utilizado con una cláusula WHERE para eliminar registros específicos.

```sql
TRUNCATE TABLE table_name; 
```

ALTER TABLE ADD COLUMN: Este comando se utiliza para agregar una nueva columna a una tabla existente. La sintaxis es 
```SQL
ALTER TABLE nombre_de_la_tabla ADD nombre_de_la_columna tipo_de_dato;
```
 
 Por ejemplo, ALTER TABLE empleados ADD nombre_departamento VARCHAR(50) agregará una nueva columna llamada "nombre_departamento" de tipo cadena a la tabla "empleados".

ALTER TABLE ALTER COLUMN: Se emplea para modificar el tipo de dato de una columna existente en una tabla. La sintaxis es:

```SQL
ALTER TABLE nombre_de_la_tabla ALTER COLUMN nombre_de_la_columna nuevo_tipo_de_dato;
```

Por ejemplo, ALTER TABLE empleados ALTER COLUMN nombre_departamento VARCHAR(MAX) cambiará el tipo de dato de la columna "nombre_departamento" a un tipo de cadena con longitud máxima permitida.

ALTER TABLE DROP COLUMN: Este comando se utiliza para eliminar una columna de una tabla existente. La sintaxis es:  

```SQL
ALTER TABLE nombre_de_la_tabla DROP COLUMN nombre_de_la_columna 
```

Por ejemplo, ALTER TABLE empleados DROP COLUMN nombre_departamento eliminará la columna "nombre_departamento" de la tabla "empleados".

Punto de atención 

Cuando cambias el tipo de dato de una columna en una tabla SQL usando el comando ALTER COLUMN , pueden ocurrir varias situaciones dependiendo del sistema de gestión de bases de datos (DBMS) y el tipo de cambio. Aquí están las posibles consecuencias:

- Conversión automática: Algunas bases de datos intentan convertir automáticamente los valores existentes al nuevo tipo de dato. Por ejemplo, al cambiar de VARCHAR a INT , los valores numéricos se convierten en enteros, mientras que los valores no numéricos pueden generar errores o convertirse en valores nulos, dependiendo de la configuración de la base de datos.
- Errores de conversión: Si los valores existentes no son compatibles con el nuevo tipo de dato y no pueden convertirse de forma segura, la base de datos generará errores de conversión, lo que puede hacer que la operación falle. Deberás corregir estos problemas antes de realizar el cambio.
- Pérdida de datos: En algunos casos, la base de datos puede permitir la alteración sin errores, pero los datos no compatibles pueden truncarse o perderse, lo que resulta en la pérdida de información importante.
- Valores nulos: Dependiendo de la configuración, los valores que no se pueden convertir pueden establecerse automáticamente como nulos ( NULL ) en lugar de generar errores. Esto puede ser útil para evitar la pérdida de datos, pero deberás manejar los valores nulos en tus consultas y aplicaciones.

## Ejemplos prácticos 

Continuando con la tabla de empleados creada en ejemplos prácticos anteriores.

Para agregar una nueva columna llamada NombreDepartamento de tipo VARCHAR(50) a la tabla Empleado:
```SQL
ALTER TABLE Empleado ADD NombreDepartamento VARCHAR(50);
```
Para cambiar el tipo de dato de la columna NombreDepartamento a VARCHAR(MAX):
```SQL
ALTER TABLE Empleado ALTER COLUMN NombreDepartamento VARCHAR(MAX);
```
Para eliminar la columna NombreDepartamento de la tabla Empleado:
```SQL
ALTER TABLE Empleado DROP COLUMN NombreDepartamento;
```
Para agregar una nueva columna Salario de tipo DECIMAL(10, 2) con un valor predeterminado de 0.00:
```SQL
ALTER TABLE Empleado ADD Salario DECIMAL(10, 2) DEFAULT 0.00;
```


