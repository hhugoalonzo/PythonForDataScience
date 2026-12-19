BEGIN TRANSACTION;
CREATE TABLE ice_cream_flavors(
        id INTEGER PRIMARY KEY,
        flavor TEXT,
        rating INTEGER
    );
INSERT INTO "ice_cream_flavors" VALUES(1,'Chocolate',10);
INSERT INTO "ice_cream_flavors" VALUES(2,'Fresa',8);
INSERT INTO "ice_cream_flavors" VALUES(3,'Menta',9);
INSERT INTO "ice_cream_flavors" VALUES(4,'Chocolate',10);
INSERT INTO "ice_cream_flavors" VALUES(5,'Fresa',8);
INSERT INTO "ice_cream_flavors" VALUES(6,'Menta',9);
INSERT INTO "ice_cream_flavors" VALUES(7,'Mazapan',8);
INSERT INTO "ice_cream_flavors" VALUES(8,'Platano',9);
INSERT INTO "ice_cream_flavors" VALUES(9,'limin',8);
INSERT INTO "ice_cream_flavors" VALUES(10,'naranja',10);
INSERT INTO "ice_cream_flavors" VALUES(11,'Mango',10);
INSERT INTO "ice_cream_flavors" VALUES(12,'Manzana',8);
INSERT INTO "ice_cream_flavors" VALUES(13,'Durazno',8);
INSERT INTO "ice_cream_flavors" VALUES(14,'Coco',5);
CREATE TABLE toppings(
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL);
INSERT INTO "toppings" VALUES(1,'granola');
INSERT INTO "toppings" VALUES(2,'chocolate');
INSERT INTO "toppings" VALUES(3,'amaranto');
INSERT INTO "toppings" VALUES(4,'avena');
COMMIT;
