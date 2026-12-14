-- Creacion de la tabla --
CREATE TABLE Ventas (
    OrderId INT  PRIMARY KEY, 
    OrderDate DATE, 
    DeliveredDate DATE, 
    OrderStatus VARCHAR(20) NOT NULL DEFAULT 'PENDIENTE',
    CONSTRAINT CK_Order_Status CHECK (
        OrderStatus IN ('PENDIENTE', 'EN_PROCESO', 'COMPLETADA', 'CANCELADA')
    ),
    ClientName VARCHAR(255),
    ClientAddress VARCHAR(255),
    OnlinePurchase BIT,
    PaymentMethod VARCHAR(20) NOT NULL DEFAULT 'Cash',
    CONSTRAINT CK_Payment_Method CHECK (
        PaymentMethod IN ('CREDIT', 'DEBIT', 'CASH')
    ),
    Subtotal DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    Notes VARCHAR(255) 
);

-- Insertar datos en la tabla Ventas
INSERT INTO Ventas (
    OrderId, 
    OrderDate, 
    DeliveredDate, 
    OrderStatus, 
    ClientName, 
    ClientAddress, 
    OnlinePurchase, 
    PaymentMethod, 
    Subtotal, 
    Notes
)
VALUES 
-- Registro 1: Pedido completado con compra en línea y tarjeta de crédito
(1, '2026-12-01', '2026-12-05', 'COMPLETADA', 'Juan Pérez', 'Calle Falsa 123, Madrid, España', 1, 'CREDIT', 150.50, 'Entregar en la puerta principal'),

-- Registro 2: Pedido en proceso con compra en línea y tarjeta de débito
(2, '2026-12-10', NULL, 'EN_PROCESO', 'María Gómez', 'Av. Siempre Viva 456, CDMX, México', 1, 'DEBIT', 89.99, 'Llamar al cliente antes de entregar'),

-- Registro 3: Pedido pendiente, compra en tienda física y pago en efectivo
(3, '2026-12-12', NULL, 'PENDIENTE', 'Carlos Ruiz', 'Jirón de la Unión 789, Lima, Perú', 0, 'CASH', 250.00, NULL),

-- Registro 4: Pedido cancelado
(4, '2026-12-13', NULL, 'CANCELADA', 'Ana Torres', 'Calle 10 # 20-30, Bogotá, Colombia', 1, 'CREDIT', 45.75, 'Cliente canceló por falta de stock'),

-- Registro 5: Pedido pendiente del día de hoy (14 de diciembre de 2026)
(5, '2026-12-14', NULL, 'PENDIENTE', 'Luis Martínez', 'Av. Corrientes 1234, Buenos Aires, Argentina', 0, 'CASH', 320.10, 'Pedido especial con envoltorio para regalo');

-- Cambiar el nombre de la tabla --
EXEC sp_rename 'dbo.Ventas', 'Ordenes';--

-- Agregar columna de fecha de envio
ALTER TABLE dbo.Ordenes ADD ShippingDate DATE;

-- Cambiar el nombre  de la columna 
EXEC sp_rename 'dbo.Ordenes.OnlinePurchase', 'FlagOnlinePurchase', 'COLUMN';

---SELECT * FROM Ordenes;

-- Creacion de la tabla --
CREATE TABLE Prueba (
    ColumnaPrueba VARCHAR(200)
);

INSERT INTO Prueba (
    ColumnaPrueba
)
VALUES 
('random 1'), 
('random 2'), 
('random 3'), 
('random 4'), 
('random 5');

-- Eliminar la tabla --
TRUNCATE TABLE Prueba;


DROP TABLE Prueba;