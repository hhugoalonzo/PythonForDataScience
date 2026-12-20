BEGIN TRANSACTION;
CREATE TABLE Clientes(
        CustomerId INTEGER PRIMARY KEY,
        CustomerName TEXT,
        ContactName TEXT,
        Address TEXT,
        City TEXT,
        PostalCode TEXT,
        Country TEXT
    );
INSERT INTO "Clientes" VALUES(1,'Ricardo Adocicados','Janete Limeira','Av. Copacabana, 267','Rio de Janeiro','02389-890','Brazil');
INSERT INTO "Clientes" VALUES(2,'Lonesome Pine Restaurant','Fran Wilson','89 Chiaroscuro Rd.','Portland','97219','USA');
INSERT INTO "Clientes" VALUES(3,'Romero y tomillo','Alejandra Camino','Gran V?a, 1','Madrid','28001','Spain');
INSERT INTO "Clientes" VALUES(4,'The Big Cheese','Liz Nixon','89 Jefferson Way Suite 2','Portland','97201','USA');
INSERT INTO "Clientes" VALUES(5,'La maison d''Asie','Annette Roulet','1 rue Alsace-Lorraine','Toulouse','31000','France');
COMMIT;
