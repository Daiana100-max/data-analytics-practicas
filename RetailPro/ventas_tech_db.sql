-- Motor utilizado: SQL Server (SSMS)
-- Checkpoint de ingeniería de datos · TechStore
-- Autora: Daiana Gisele Aguirregomezcorta Polo
-- Al repetir el script se reemplazan las cinco tablas de práctica y sus datos.

-- Preparación de la base
IF DB_ID(N'Ventas_Tech_DB') IS NULL
    EXEC (N'CREATE DATABASE [Ventas_Tech_DB];');
GO

USE [Ventas_Tech_DB];
GO

-- === SECCIÓN 1: DROP ===
IF DB_NAME() <> N'Ventas_Tech_DB'
    THROW 50000, N'Seleccioná Ventas_Tech_DB antes de ejecutar este script.', 1;

DROP TABLE IF EXISTS dbo.ventas;
DROP TABLE IF EXISTS dbo.productos;
DROP TABLE IF EXISTS dbo.clientes;
DROP TABLE IF EXISTS dbo.segmentos_cliente;
DROP TABLE IF EXISTS dbo.categorias;
GO

-- === SECCIÓN 2: CREATE ===
IF DB_NAME() <> N'Ventas_Tech_DB'
    THROW 50000, N'Seleccioná Ventas_Tech_DB antes de ejecutar este script.', 1;

CREATE TABLE dbo.categorias (
    id_categoria INT NOT NULL PRIMARY KEY,
    nombre_categoria VARCHAR(50) NOT NULL,
    descripcion VARCHAR(200) NULL
);

CREATE TABLE dbo.segmentos_cliente (
    id_segmento INT NOT NULL PRIMARY KEY,
    nombre_segmento VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE dbo.clientes (
    id_cliente INT NOT NULL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) NULL UNIQUE,
    ciudad VARCHAR(50) NULL,
    fecha_registro DATE NOT NULL,
    id_segmento INT NOT NULL,
    CONSTRAINT FK_clientes_segmentos_cliente FOREIGN KEY (id_segmento)
        REFERENCES dbo.segmentos_cliente (id_segmento)
);

CREATE TABLE dbo.productos (
    id_producto INT NOT NULL PRIMARY KEY,
    nombre_producto VARCHAR(100) NOT NULL,
    id_categoria INT NOT NULL,
    precio DECIMAL(10,2) NOT NULL,
    stock INT DEFAULT (0),
    activo BIT DEFAULT (1),
    CONSTRAINT FK_productos_categorias FOREIGN KEY (id_categoria)
        REFERENCES dbo.categorias (id_categoria)
);

CREATE TABLE dbo.ventas (
    id_venta INT NOT NULL PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    -- Precio aplicado al momento de la venta.
    precio_unitario DECIMAL(10,2) NOT NULL,
    fecha_venta DATE NOT NULL,
    CONSTRAINT FK_ventas_clientes FOREIGN KEY (id_cliente)
        REFERENCES dbo.clientes (id_cliente),
    CONSTRAINT FK_ventas_productos FOREIGN KEY (id_producto)
        REFERENCES dbo.productos (id_producto)
);

-- === SECCIÓN 3: INSERT ===

INSERT INTO dbo.categorias (id_categoria, nombre_categoria, descripcion) VALUES
  (1, N'Computación',    'Laptops, PCs y monitores'),
  (2, 'Accesorios',     N'Periféricos y complementos'),
  (3, 'Audio',          'Auriculares y parlantes'),
  (4, 'Almacenamiento', 'Discos y memorias');

-- Segmentos de ejemplo incorporados para el Módulo 5.
INSERT INTO dbo.segmentos_cliente (id_segmento, nombre_segmento) VALUES
  (1, 'Consumidor final'),
  (2, 'Profesional'),
  (3, 'Empresa');

INSERT INTO dbo.clientes (id_cliente, nombre, email, ciudad, fecha_registro, id_segmento) VALUES
  (1, N'María López',  'maria@mail.com',  'Buenos Aires', '2024-01-05', 1),
  (2, 'Carlos Ruiz',  'carlos@mail.com', N'Córdoba',      '2024-01-10', 2),
  (3, N'Ana Gómez',    'ana@mail.com',    'Rosario',      '2024-02-01', 1),
  (4, 'Pedro Sanz',   'pedro@mail.com',  'Mendoza',      '2024-02-15', 3),
  (5, 'Laura Torres', 'laura@mail.com',  N'Tucumán',      '2024-03-01', 2);

INSERT INTO dbo.productos (id_producto, nombre_producto, id_categoria, precio, stock, activo) VALUES
  (1, 'Laptop Pro 15',      1, 1200.00, 15, 1),
  (2, N'Mouse Inalámbrico',  2,   28.00, 80, 1),
  (3, 'Monitor 4K 27',      1,  450.00, 12, 1),
  (4, 'Auriculares BT Pro', 3,  120.00, 35, 1),
  (5, 'SSD Externo 1TB',    4,  130.00, 18, 1),
  (6, N'Teclado Mecánico',   2,   95.00, 40, 1);

INSERT INTO dbo.ventas (id_venta, id_cliente, id_producto, cantidad, precio_unitario, fecha_venta) VALUES
  ( 1, 1, 1, 2, 1200.00, '2024-03-05'),
  ( 2, 2, 2, 5,   28.00, '2024-03-06'),
  ( 3, 3, 3, 1,  450.00, '2024-03-07'),
  ( 4, 1, 4, 2,  120.00, '2024-03-08'),
  ( 5, 4, 5, 3,  130.00, '2024-03-10'),
  ( 6, 2, 6, 4,   95.00, '2024-03-11'),
  ( 7, 5, 1, 1, 1200.00, '2024-03-12'),
  ( 8, 3, 2, 8,   28.00, '2024-03-13'),
  ( 9, 4, 4, 1,  120.00, '2024-03-14'),
  (10, 5, 3, 2,  450.00, '2024-03-15');

-- === SECCIÓN 4: VALIDACIÓN ===
SELECT * FROM dbo.categorias;  -- esperado: 4 filas
SELECT * FROM dbo.clientes;  -- esperado: 5 filas
SELECT * FROM dbo.productos;  -- esperado: 6 filas
SELECT * FROM dbo.ventas;  -- esperado: 10 filas
SELECT * FROM dbo.segmentos_cliente;  -- esperado: 3 filas
