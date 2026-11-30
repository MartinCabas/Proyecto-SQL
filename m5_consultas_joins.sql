-- Consulta 1:(INNER JOIN)
-- Propósito: generar una vista completa para análisis.

SELECT
    v.Fecha_Venta,
    c.Id_Cliente,
    c.Nombre AS Cliente,
    c.Ciudad,
    p.Nombre_Producto,
    cat.Nombre_Categoria,
    v.Cantidad,
    v.Precio_Unitario,
    v.Cantidad * v.Precio_Unitario AS Total_Venta
FROM VENTAS v
INNER JOIN CLIENTES c
    ON v.Id_Cliente = c.Id_Cliente
INNER JOIN PRODUCTOS p
    ON v.Id_Producto = p.Id_Producto
INNER JOIN CATEGORIAS cat
    ON p.Id_Categoria = cat.Id_Categoria;

-- Hallazgo:
-- La consulta integra clientes, productos y categorías en una sola vista lista para análisis.

-- Consulta 2: Clientes sin ventas (LEFT JOIN)
-- Propósito: detectar clientes registrados que nunca realizaron compra

SELECT
    c.Nombre,
    c.Email,
    c.Fecha_Registro
FROM CLIENTES c
LEFT JOIN VENTAS v
    ON c.Id_Cliente = v.Id_Cliente
WHERE v.Id_Cliente IS NULL;
-- Hallazgo:
-- No se encontraron clientes sin compras.
-- CRM no requiere acciones de recuperación en este conjunto de datos.

-- Consulta 3: Productos sin ventas (LEFT JOIN)
-- Propósito: identificar productos sin movimiento.

SELECT
    p.Nombre_Producto,
    cat.Nombre_Categoria,
    p.Precio
FROM PRODUCTOS p
LEFT JOIN VENTAS v
    ON p.Id_Producto = v.Id_Producto
LEFT JOIN CATEGORIAS cat
    ON p.Id_Categoria = cat.Id_Categoria
WHERE v.Id_Producto IS NULL;
-- Hallazgo:
-- No se encontraron productos sin ventas.
-- Todo el catálogo registra movimiento.

-- Consulta 4: Consolidado por canal (UNION ALL)
-- Propósito: comparar facturación por canal.

SELECT
    canal,
    SUM(total) AS total_canal
FROM
(
    SELECT
        Fecha_Venta,
        Cantidad * Precio_Unitario AS total,
        'Online' AS canal
    FROM VENTAS
    WHERE Fecha_Venta <= '2024-03-10'

    UNION ALL

    SELECT
        Fecha_Venta,
        Cantidad * Precio_Unitario AS total,
        'Presencial' AS canal
    FROM VENTAS
    WHERE Fecha_Venta > '2024-03-10'

) consolidado
GROUP BY canal;
-- Hallazgo:
-- El canal Online generó mayor facturación que el canal Presencial.
-- Conviene profundizar las estrategias comerciales digitales.