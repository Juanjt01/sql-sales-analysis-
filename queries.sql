-- 1. PRODUCTOS MÁS VENDIDOS
SELECT p.Nombre,
       SUM(fp.Cantidad) AS total_vendido
FROM FACT_PROD fp
JOIN PRODUCTOS p ON fp.producto_id = p.id
GROUP BY p.Nombre
ORDER BY total_vendido DESC;

-- 2. INGRESOS POR PRODUCTO
SELECT p.Nombre,
       SUM(fp.Cantidad * pr.precio_promedio) AS ingresos
FROM FACT_PROD fp
JOIN PRODUCTOS p ON fp.producto_id = p.id
JOIN (
    SELECT producto_id, AVG(Precio) AS precio_promedio
    FROM PRECIO
    GROUP BY producto_id
) pr ON p.id = pr.producto_id
GROUP BY p.Nombre
ORDER BY ingresos DESC;

-- 3. VENTAS POR MES
SELECT strftime('%Y-%m', f.Fecha) AS mes,
       SUM(fp.Cantidad) AS total_ventas
FROM FACTURA f
JOIN FACT_PROD fp ON f.id = fp.factura_id
GROUP BY mes
ORDER BY mes;

-- 4. ANÁLISIS DE INVENTARIO
SELECT p.Nombre,
       SUM(fp.Cantidad) AS vendidos,
       s.Cantidad AS stock
FROM PRODUCTOS p
JOIN FACT_PROD fp ON p.id = fp.producto_id
JOIN STOCK s ON p.id = s.Product_id
GROUP BY p.Nombre, s.Cantidad
ORDER BY vendidos DESC;