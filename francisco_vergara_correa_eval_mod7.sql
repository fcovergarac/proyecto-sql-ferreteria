-- Evaluación módulo 7 - ABP
--Estudiante: Francisco Javier Vergara Correa
--Bootcamp: Análisis de Datos


--lección 1: las bases de datos relacionales
-- Una base de datos relacional permite organizar información en tablas que se relacionan entre sí mediante claves primarias y foráneas.
-- Las ventajas del uso de plantillas son que evitan duplicación, asegura integridad de datos y permite consultas de mayor complejidad.

-- Creación de estructura mínima en SQLite con nombre y propósito del sistema
-- Se crea tabla Clientes
CREATE TABLE Clientes ( --tabla Clientes almacena datos básicos de clientes
    id_cliente INTEGER PRIMARY KEY AUTOINCREMENT, -- llave primaria, por defecto es autoincremental, pero para claridad se incluye AUTOINCREMENT
    nombre TEXT NOT NULL,
    apellido TEXT NOT NULL,
    ciudad TEXT,
    email TEXT UNIQUE, -- con UNIQUE sea asegura que los valores de email sean unicos para cada registro
    telefono TEXT
);

-- se crea tabla Productos
CREATE TABLE Productos ( -- tabla Productos es la lista de productos incluyendo su precio y categoría..
    id_producto INTEGER PRIMARY KEY AUTOINCREMENT, -- llave primaria, por defecto es autoincremental, pero para claridad se incluye AUTOINCREMENT
    nombre TEXT NOT NULL,
    categoria TEXT,
    precio REAL NOT NULL
);

-- se crea tabla Ventas
CREATE TABLE Ventas ( -- tabla Ventas registra las transacciones, va relacionada a tabla Clientes y Productos
    id_venta INTEGER PRIMARY KEY AUTOINCREMENT,
    id_cliente INTEGER NOT NULL,
    id_producto INTEGER NOT NULL,
    id_empleado INTEGER NOT NULL,
    id_metodo INTEGER NOT NULL,
    fecha DATE NOT NULL,
    cantidad INTEGER NOT NULL,
    total NUMERIC,
    FOREIGN KEY (id_cliente) REFERENCES Clientes(id_cliente), --llave foranea que conecta con tabla Clientes a través de id_cliente
    FOREIGN KEY (id_producto) REFERENCES Productos(id_producto), -- llave foranea que conecta con tabla Prodcutos a través de id_producto.
    FOREIGN KEY (id_empleado) REFERENCES Empleados(id_empleado),
    FOREIGN KEY (id_metodo) REFERENCES MetodosPago(id_metodo)
);

--se crea tabla Empleados (será útil para saber quién vendió qué...
CREATE TABLE Empleados (
    id_empleado INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre TEXT NOT NULL,
    apellido TEXT NOT NULL,
    cargo TEXT,
    email TEXT UNIQUE
);

-- se crea table Metodos de Pago (permitirá analizar ventas segun tipo de pago)
CREATE TABLE MetodosPago (
    id_metodo INTEGER PRIMARY KEY AUTOINCREMENT,
    descripcion TEXT NOT NULL
);

DROP TABLE IF EXISTS Clientes; -- eliminar si ya existe para recrearla
DROP TABLE IF EXISTS Ventas; -- eliminar si ya existe para recrearla
DROP TABLE IF EXISTS Productos; -- eliminar si ya existe para recrearla
DROP TABLE IF EXISTS Empleados; -- eliminar si ya existe para recrearla
DROP TABLE IF EXISTS MetodosPago; -- eliminar si ya existe para recrearla

--Lección 2: Consultas a una sola tabla

--Tabla de Clientes se creó en lección anterios. Ahora se insertan registros en tabla Clientes
INSERT INTO Clientes (nombre, apellido, ciudad, email, telefono) VALUES
('Juan', 'Pérez', 'Santiago', 'juan.perez@ferreteria.cl', '912345678'),
('María', 'González', 'Valparaíso', 'maria.gonzalez@ferreteria.cl', '923456789'),
('Pedro', 'Ramírez', 'Concepción', 'pedro.ramirez@ferreteria.cl', '934567890'),
('Carolina', 'Torres', 'Puerto Montt', 'carolina.torres@ferreteria.cl', '945678901'),
('Andrés', 'Muñoz', 'Rancagua', 'andres.munoz@ferreteria.cl', '956789012'),
('Sofía', 'López', 'La Serena', 'sofia.lopez@ferreteria.cl', '967890123'),
('Felipe', 'Castro', 'Antofagasta', 'felipe.castro@ferreteria.cl', '978901234'),
('Valentina', 'Silva', 'Temuco', 'valentina.silva@ferreteria.cl', '989012345'),
('Ricardo', 'Fernández', 'Iquique', 'ricardo.fernandez@ferreteria.cl', '990123456'),
('Camila', 'Rojas', 'Curicó', 'camila.rojas@ferreteria.cl', '901234567');

--se insertan registro en tabla Productos
INSERT INTO Productos (nombre, categoria, precio) VALUES
('Martillo', 'Herramientas', 8500),
('Destornillador plano', 'Herramientas', 2500),
('Destornillador cruz', 'Herramientas', 2700),
('Taladro eléctrico', 'Herramientas eléctricas', 45000),
('Sierra circular', 'Herramientas eléctricas', 60000),
('Clavos 2” caja 100u', 'Fijaciones', 1500),
('Tornillos madera 3cm caja 50u', 'Fijaciones', 2000),
('Llave inglesa', 'Herramientas', 7500),
('Alicate universal', 'Herramientas', 5000),
('Broca 8mm', 'Accesorios', 1200),
('Broca 10mm', 'Accesorios', 1500),
('Pintura látex blanca 1L', 'Pinturas', 6500),
('Pintura esmalte negro 1L', 'Pinturas', 7200),
('Rodillo pintura', 'Accesorios', 3500),
('Brocha 2”', 'Accesorios', 1800),
('Cemento saco 25kg', 'Materiales', 7500),
('Arena saco 25kg', 'Materiales', 4000),
('Plancha zinc 2x1m', 'Materiales', 12000),
('Tubos PVC 1m', 'Materiales', 2500),
('Cable eléctrico 10m', 'Electricidad', 8000);

--se insertan registros en tabla Empleados
INSERT INTO Empleados (nombre, apellido, cargo, email) VALUES
('Luis', 'Morales', 'Vendedor', 'luis.morales@ferreteria.cl'),
('Paula', 'Herrera', 'Cajera', 'paula.herrera@ferreteria.cl'),
('Diego', 'Fuentes', 'Vendedor', 'diego.fuentes@ferreteria.cl'),
('Natalia', 'Vega', 'Supervisor', 'natalia.vega@ferreteria.cl'),
('Jorge', 'Campos', 'Bodega', 'jorge.campos@ferreteria.cl'),
('Fernanda', 'Araya', 'Cajera', 'fernanda.araya@ferreteria.cl');

--se insertan registros en tabla Métodos de pago
INSERT INTO MetodosPago (descripcion) VALUES
('Efectivo'),
('Tarjeta de crédito'),
('Transferencia bancaria');

-- se insertan registros en tabla Ventas
INSERT INTO Ventas (id_cliente, id_producto, id_empleado, id_metodo, fecha, cantidad, total) VALUES --se pobla de registros al final dado que contiene referencias a otras tablas de las que depente...
(1, 1, 1, 1, '2026-03-01', 2, 17000),
(2, 4, 2, 2, '2026-03-02', 1, 45000),
(3, 6, 3, 1, '2026-03-02', 5, 7500),
(4, 12, 2, 3, '2026-03-03', 2, 13000),
(5, 16, 1, 1, '2026-03-03', 3, 22500),
(6, 20, 4, 2, '2026-03-04', 1, 8000),
(7, 5, 3, 1, '2026-03-04', 1, 60000),
(8, 9, 2, 2, '2026-03-05', 2, 10000),
(9, 15, 1, 3, '2026-03-05', 4, 7200),
(10, 18, 5, 1, '2026-03-06', 1, 12000),
(1, 7, 6, 2, '2026-03-06', 2, 4000),
(2, 11, 2, 1, '2026-03-07', 3, 4500),
(3, 13, 3, 3, '2026-03-07', 1, 7200),
(4, 2, 1, 1, '2026-03-08', 1, 2500),
(5, 19, 4, 2, '2026-03-08', 5, 12500);



-- Prueba a consultas simples sobre tabla
--Seleccionar todos los registros de las tablas, ejecutar por separado
SELECT * FROM Clientes;
SELECT * FROM Productos;
SELECT * FROM Empleados;
SELECT * FROM MetodosPago;
SELECT * FROM Ventas;

-- filtrar clientes por ciudad
SELECT * FROM Clientes
WHERE ciudad = 'Curicó';

--Filtrar clientes por nombre
SELECT * FROM Clientes
WHERE nombre = 'Valentina';

--filtrar productos de categoria pinturas
SELECT * FROM Productos
WHERE categoria = 'Pinturas';

--filtrar empleados que sean vendedores
SELECT * FROM Empleados
WHERE cargo = 'Vendedor';

--Lección 3: consulta a tablas relacionadas
-- tablas Productos y Ventas creadas en lecciones anteriores, al igual que el establecimiento de claves primarias y foráneas

-- consulta para concer los clientes con sus respectivas compras
SELECT 
    c.nombre || ' ' || c.apellido AS Cliente, -- las barras || permiten concatenar nombre y appellido.
    p.nombre AS Producto,
    v.fecha AS Fecha,
    v.cantidad AS Cantidad,
    v.total AS Total
FROM Ventas v
JOIN Clientes c ON v.id_cliente = c.id_cliente
JOIN Productos p ON v.id_producto = p.id_producto;


--adicionalmente.. qué empleado realizó la venta? con qué medio de pago?
SELECT 
    v.id_venta,
    c.nombre || ' ' || c.apellido AS Cliente,
    p.nombre AS Producto,
    e.nombre || ' ' || e.apellido AS Empleado,
    m.descripcion AS MetododePago,
    v.fecha AS Fecha,
    v.total AS Total
FROM Ventas v
JOIN Clientes c ON v.id_cliente = c.id_cliente
JOIN Productos p ON v.id_producto = p.id_producto
JOIN Empleados e ON v.id_empleado = e.id_empleado
JOIN MetodosPago m ON v.id_metodo = m.id_metodo;

--Lección 4: Consultas agrupadas
-- Total de ventas por clientes
SELECT
    c.nombre || ' ' || c.apellido AS Cliente,
    SUM(v.total) AS TotalGastado,
    COUNT(v.id_venta) AS NumeroCompras
FROM Ventas v
JOIN Clientes c ON v.id_cliente = c.id_cliente
GROUP BY c.id_cliente
ORDER BY TotalGastado DESC;

-- total de ventas por producto
SELECT
    p.nombre AS Producto,
    SUM(v.cantidad) AS UnidadesVendidas,
    SUM(v.total) AS TotalVentas
FROM Ventas v
JOIN Productos p ON v.id_producto = p.id_producto
GROUP BY p.id_producto
ORDER BY TotalVentas DESC;

-- promedio de gasto por cliente
SELECT 
    c.nombre || ' ' || c.apellido AS Cliente,
    AVG(v.total) AS PromedioPorCompra
FROM Ventas v
JOIN Clientes c ON v.id_cliente = c.id_cliente
GROUP BY c.id_cliente
ORDER BY PromedioPorCompra DESC;

-- promedio de ventas por método de pago utilizado
SELECT
    m.descripcion AS MetodoPago,
    COUNT(v.id_venta) AS NumeroVentas,
    SUM(v.total) AS TotalIngresos
FROM Ventas v
JOIN MetodosPago m ON v.id_metodo = m.id_metodo
GROUP BY m.id_metodo;


-- Lección 5: Consultas Anidadas

--Clientes con más de una comrpa usando subconsulta
SELECT
    c.nombre || ' ' || c.apellido AS Cliente,
    (SELECT COUNT(*)
    FROM Ventas v2 --v2 se usa con un 2 para separarlo de la venta en la consulta general (v)
    WHERE v2.id_cliente = c.id_cliente) AS NumeroCompras
FROM Clientes c
WHERE (SELECT COUNT(*)
        FROM Ventas v3 -- aqui se usa v3 porque otra vez se refiere a ventas pero en otra subconsulta...
        WHERE v3.id_cliente = c.id_cliente) > 1;
        
--Misma pregunta anterior, pero usando HAVING sale más simple...
SELECT
    c.nombre || ' ' || c.apellido AS Cliente,
    COUNT(v.id_venta) AS NumeroCompras
FROM Ventas v
JOIN Clientes c ON v.id_cliente = c.id_cliente
GROUP BY c.id_cliente
HAVING COUNT(v.id_venta) > 1;

-- Producto más vendido usando subconsultas
SELECT
    p.nombre AS Producto,
    SUM(v.cantidad) AS UnidadesVendidas
FROM Ventas v
JOIN Productos p ON v.id_producto = p.id_producto
GROUP BY p.id_producto
HAVING SUM(v.cantidad) = (
    SELECT MAX(TotalUnidades)
    FROM (
        SELECT SUM(v2.cantidad) AS TotalUnidades
        FROM Ventas v2
        GROUP BY v2.id_producto
    )
);

--Cliente que más gastó en total usando subconsultas
SELECT
    c.nombre || ' ' || c.apellido AS Cliente,
    SUM(v.total) AS TotalGastado
FROM Ventas v
JOIN Clientes c ON v.id_cliente = c.id_cliente
GROUP BY c.id_cliente
HAVING SUM(v.total) = (
    SELECT MAX(TotalCliente)
    FROM (
        SELECT SUM(v2.total) AS TotalCliente
        FROM Ventas v2
        GROUP BY v2.id_cliente
    )
);

--Lección 6: Creación y manipulación de tablas
--modificación de tabla productos agregando columna 'stock'
ALTER TABLE Productos -- con ALTER TABLE se puede modificar la tabla
ADD COLUMN stock INTEGER DEFAULT 0; -- con Default, en caso de no ingresar dato por defecto guardará 0.

SELECT * FROM Productos LIMIT 5; -- veamos con un select * si se agergó la columna stock... (con limit 5 solo se muestran 5 registros de la tabla completa)

--ahora que existe columna stock, cargo el stock de productos..
UPDATE Productos SET stock = 50 WHERE id_producto = 1;  -- Martillo
UPDATE Productos SET stock = 30 WHERE id_producto = 2;  -- Destornillador plano
UPDATE Productos SET stock = 30 WHERE id_producto = 3;  -- Destornillador cruz
UPDATE Productos SET stock = 20 WHERE id_producto = 4;  -- Taladro eléctrico
UPDATE Productos SET stock = 15 WHERE id_producto = 5;  -- Sierra circular
UPDATE Productos SET stock = 200 WHERE id_producto = 6; -- Clavos 2” caja 100u
UPDATE Productos SET stock = 150 WHERE id_producto = 7; -- Tornillos madera 3cm
UPDATE Productos SET stock = 25 WHERE id_producto = 8;  -- Llave inglesa
UPDATE Productos SET stock = 40 WHERE id_producto = 9;  -- Alicate universal
UPDATE Productos SET stock = 60 WHERE id_producto = 10; -- Broca 8mm
UPDATE Productos SET stock = 60 WHERE id_producto = 11; -- Broca 10mm
UPDATE Productos SET stock = 35 WHERE id_producto = 12; -- Pintura látex blanca
UPDATE Productos SET stock = 30 WHERE id_producto = 13; -- Pintura esmalte negro
UPDATE Productos SET stock = 50 WHERE id_producto = 14; -- Rodillo pintura
UPDATE Productos SET stock = 70 WHERE id_producto = 15; -- Brocha 2”
UPDATE Productos SET stock = 100 WHERE id_producto = 16;-- Cemento saco 25kg
UPDATE Productos SET stock = 80 WHERE id_producto = 17; -- Arena saco 25kg
UPDATE Productos SET stock = 20 WHERE id_producto = 18; -- Plancha zinc
UPDATE Productos SET stock = 100 WHERE id_producto = 19;-- Tubos PVC 1m
UPDATE Productos SET stock = 40 WHERE id_producto = 20; -- Cable eléctrico 10m

SELECT * FROM Productos LIMIT 10;

--Actualizar stock luego de una venta (ejemplo para la venta de 2 unidades de martillo(id_producto = 1). Tiene stock 50 unidades, luego de la venta debería bajar a 48
UPDATE Productos 
SET stock = stock - (
    SELECT cantidad -- subconsulta para obtener la cantidad vendida en la venta especifica y luego restarla al stock
    FROM Ventas
    WHERE id_producto = 1 AND id_venta = 1
)
WHERE id_producto = 1;

--SELECT * FROM Ventas;
SELECT * From Productos;

--Automatización con TRIGGER para que luego de cada venta disminuya el stock...
CREATE TRIGGER actualiza_stock
AFTER INSERT ON Ventas
BEGIN
    UPDATE Productos
    SET stock = stock - NEW.cantidad
    WHERE id_producto = NEW.id_producto;
END;

--prueba del trigger ingresando una venta, destornillador plano con stock 30 debería bajar a 25
INSERT INTO Ventas (id_cliente, id_producto, id_empleado, id_metodo, fecha, cantidad, total) VALUES
(6, 2, 4, 2, '2026-03-02', 5, 12500);

SELECT * 
FROM Productos 
WHERE id_producto = 2;

-- ELiminar un producto obsoleto (tener precaución porque si el producto tiene ventas habrá error por inconsistencias al tener la restricción de llave foranea
-- por ejemplo en caso de querer eliminar producto con id_producto = 19, tengo que borrar primero sus ventas para que no de error..
DELETE FROM Ventas
WHERE id_producto = 19; -- hay una venta de este producto

SELECT * 
FROM Ventas
WHERE id_producto =19;

--ahora podemos eliminar el producto con id_producto=19 de la tabla Productos
DELETE FROM Productos
WHERE id_producto = 19;

SELECT * 
FROM Productos
WHERE id_producto = 19; -- ya no aparece, fue eliminado el producto..

-- Otra manera más realista es usar CASCADE cuando se crea la llave foranea en la tabla Ventas con referencia a Productos, asi: FOREIGN KEY (id_producto) REFERENCES Productos(id_producto) ON DELETE CASCADE

-- FIN --
