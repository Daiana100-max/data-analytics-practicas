-- RetailPro | Pre-entrega 5: consultas con JOINs
-- Autora: Daiana Gisele Aguirregomezcorta Polo
-- Motor: SQL Server
-- Ejecutar después de ventas_tech_db.sql actualizado con la dimensión segmentos_cliente.

USE [Ventas_Tech_DB];
GO

-- Consulta 1: vista base del proyecto (INNER JOIN).
-- Propósito: enriquecer cada venta con los datos que necesita Power BI.
SELECT
    v.id_venta,
    v.fecha_venta,
    c.id_cliente,
    c.nombre AS nombre_cliente,
    c.ciudad AS ciudad_cliente,
    s.nombre_segmento AS segmento_cliente,
    p.id_producto,
    p.nombre_producto,
    ca.nombre_categoria AS categoria_producto,
    v.cantidad,
    v.precio_unitario,
    v.cantidad * v.precio_unitario AS total_venta
FROM dbo.ventas AS v
INNER JOIN dbo.clientes AS c ON v.id_cliente = c.id_cliente
INNER JOIN dbo.segmentos_cliente AS s ON c.id_segmento = s.id_segmento
INNER JOIN dbo.productos AS p ON v.id_producto = p.id_producto
INNER JOIN dbo.categorias AS ca ON p.id_categoria = ca.id_categoria
ORDER BY v.fecha_venta, v.id_venta;

-- Hallazgo: Las 10 ventas de marzo de 2024 suman 6.444,00. Todas tienen cliente,
-- segmento de ejemplo y categoría, lo que permite desglosar ese total en Power BI.

-- Consulta 2: clientes sin ventas (LEFT JOIN).
-- Propósito: identificar clientes registrados a los que CRM podría contactar.
SELECT
    c.nombre AS nombre_cliente,
    c.email,
    c.fecha_registro
FROM dbo.clientes AS c
LEFT JOIN dbo.ventas AS v ON c.id_cliente = v.id_cliente
WHERE v.id_venta IS NULL
ORDER BY c.fecha_registro, c.id_cliente;

-- Hallazgo: 0 de los 5 clientes registrados están sin compras. Con esta muestra,
-- CRM no tiene clientes para una campaña de primera compra.

-- Consulta 3: productos sin ventas (LEFT JOIN).
-- Propósito: detectar artículos del catálogo sin movimiento para el área de Producto.
SELECT
    p.nombre_producto,
    ca.nombre_categoria AS categoria_producto,
    p.precio
FROM dbo.productos AS p
INNER JOIN dbo.categorias AS ca ON p.id_categoria = ca.id_categoria
LEFT JOIN dbo.ventas AS v ON p.id_producto = v.id_producto
WHERE v.id_venta IS NULL
ORDER BY p.nombre_producto, p.id_producto;

-- Hallazgo: 0 de los 6 productos quedaron sin ventas. Producto no tiene artículos
-- sin movimiento para investigar en esta muestra.

-- Consulta 4: consolidado por origen temporal (UNION ALL).
-- Propósito: comparar la facturación antes y después del corte del 11 de marzo.
-- El alias canal identifica períodos de la práctica. Cada fecha entra en un solo tramo.
SELECT
    canal,
    SUM(total) AS total_canal
FROM (
    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        N'Antes del 11/03/2024' AS canal
    FROM dbo.ventas
    WHERE fecha_venta < '20240311'

    UNION ALL

    SELECT
        fecha_venta,
        cantidad * precio_unitario AS total,
        N'Desde el 11/03/2024' AS canal
    FROM dbo.ventas
    WHERE fecha_venta >= '20240311'
) AS consolidado
GROUP BY canal
ORDER BY canal;

-- Hallazgo: Con cinco ventas en cada tramo, antes del corte se facturaron 3.620,00
-- y desde el 11 de marzo, 2.824,00. El primer tramo generó 796,00 más.
