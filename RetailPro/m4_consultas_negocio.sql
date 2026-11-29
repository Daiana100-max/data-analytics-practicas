-- RetailPro | Pre-entrega 4: consultas SQL de negocio
-- Autora: Daiana Gisele Aguirregomezcorta Polo
-- Motor: SQL Server
-- Requisito: Ventas_Tech_DB creada y cargada con el script del Módulo 3.

USE [Ventas_Tech_DB];
GO

-- Consulta 1: resumen ejecutivo mensual
-- Cada id_venta representa un pedido. El año separa el mismo mes en distintos años.
SELECT
    YEAR(fecha_venta) AS año,
    MONTH(fecha_venta) AS mes,
    SUM(cantidad * precio_unitario) AS total_facturado,
    COUNT(*) AS cantidad_pedidos,
    CAST(AVG(cantidad * precio_unitario) AS DECIMAL(38, 2)) AS ticket_promedio
FROM dbo.ventas
GROUP BY YEAR(fecha_venta), MONTH(fecha_venta)
ORDER BY año, mes;

-- Consulta 2: cinco productos con mayor facturación
SELECT TOP 5
    id_producto,
    SUM(cantidad) AS unidades_vendidas,
    SUM(cantidad * precio_unitario) AS total_facturado
FROM dbo.ventas
GROUP BY id_producto
ORDER BY total_facturado DESC, id_producto;

-- Consulta 3: clientes que hicieron más de un pedido
SELECT
    id_cliente,
    COUNT(*) AS cantidad_pedidos,
    SUM(cantidad * precio_unitario) AS total_gastado
FROM dbo.ventas
GROUP BY id_cliente
HAVING COUNT(*) > 1
ORDER BY cantidad_pedidos DESC, total_gastado DESC, id_cliente;

-- Consulta 4: facturación de cada producto frente al promedio por producto
-- La CTE devuelve una fila por producto. Cada total pesa lo mismo en el promedio.
WITH facturacion_por_producto AS (
    SELECT
        id_producto,
        SUM(cantidad * precio_unitario) AS total_facturado
    FROM dbo.ventas
    GROUP BY id_producto
)
SELECT
    id_producto,
    total_facturado,
    CASE
        WHEN total_facturado > (SELECT AVG(total_facturado) FROM facturacion_por_producto)
            THEN N'Por encima'
        WHEN total_facturado < (SELECT AVG(total_facturado) FROM facturacion_por_producto)
            THEN N'Por debajo'
        ELSE N'En el promedio'
    END AS comparacion_con_promedio
FROM facturacion_por_producto
ORDER BY total_facturado DESC, id_producto;

-- Hallazgos con los datos del Módulo 3
-- 1. En marzo de 2024 se facturaron 6.444,00 en 10 pedidos, con un ticket promedio de 644,40.
-- 2. El producto 1 lideró con 3.600,00 por 3 unidades, el 55,87 % de la facturación.
-- 3. Solo los productos 1 y 3 superaron el promedio de facturación por producto de 1.074,00.
