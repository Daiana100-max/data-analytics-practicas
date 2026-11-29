-- BodegaTech — Script de inventario
-- Autora: Daiana Gisele Aguirregomezcorta Polo
-- Fecha: 29/11/2026
-- Ejecutar en una base de práctica. El DROP elimina la tabla y sus datos.

-- SECCIÓN DDL — Definición de la tabla
DROP TABLE IF EXISTS inventario;

CREATE TABLE inventario (
    -- INT identifica cada producto con un número entero único.
    id_producto INT PRIMARY KEY,
    -- NVARCHAR conserva los acentos de los nombres y las categorías.
    nombre_producto NVARCHAR(100) NOT NULL,
    categoria NVARCHAR(50) NOT NULL,
    -- DECIMAL(10,2) guarda los precios en USD con dos decimales exactos.
    precio_unitario DECIMAL(10,2) NOT NULL,
    -- INT representa cantidades enteras de unidades.
    stock_actual INT NOT NULL,
    stock_minimo INT NOT NULL,
    -- DATE registra el día de ingreso sin la hora.
    fecha_ingreso DATE NOT NULL,
    -- BIT representa el estado en SQL Server: 1 = disponible, 0 = descontinuado.
    activo BIT NOT NULL
);

-- SECCIÓN DML — Carga inicial y operaciones del día
INSERT INTO inventario (
    id_producto, nombre_producto, categoria, precio_unitario,
    stock_actual, stock_minimo, fecha_ingreso, activo
)
VALUES
    (1, N'Laptop Pro 15', N'Computación', 1200.00, 15, 3, '2024-01-10', 1),
    (2, N'Mouse Inalámbrico', N'Accesorios', 28.00, 80, 10, '2024-01-10', 1),
    (3, N'Monitor 4K 27"', N'Computación', 450.00, 12, 2, '2024-01-15', 1),
    (4, N'Teclado Mecánico', N'Accesorios', 95.00, 40, 5, '2024-01-15', 1),
    (5, N'Laptop Basic 14', N'Computación', 650.00, 20, 3, '2024-02-01', 1),
    (6, N'Auriculares BT Pro', N'Audio', 120.00, 35, 5, '2024-02-01', 1),
    (7, N'Hub USB-C 7 puertos', N'Accesorios', 45.00, 60, 10, '2024-02-10', 1),
    (8, N'Webcam HD 1080p', N'Accesorios', 85.00, 25, 5, '2024-02-10', 1),
    (9, N'SSD Externo 1TB', N'Almacenamiento', 130.00, 18, 3, '2024-03-01', 1),
    (10, N'Parlante Bluetooth', N'Audio', 60.00, 45, 8, '2024-03-01', 1);

-- Ventas del día
UPDATE inventario
SET stock_actual = stock_actual - 3
WHERE id_producto = 1;

UPDATE inventario
SET stock_actual = stock_actual - 12
WHERE id_producto = 2;

UPDATE inventario
SET stock_actual = stock_actual - 5
WHERE id_producto = 6;

-- Producto descontinuado por el proveedor
UPDATE inventario
SET activo = 0
WHERE id_producto = 8;

-- Validación de la carga y las actualizaciones
SELECT * FROM inventario;
