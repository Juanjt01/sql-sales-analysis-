# 📊 Análisis de Ventas y Gestión de Inventario

## 🧠 Descripción del Proyecto

Este proyecto consiste en el análisis de datos de una tienda utilizando SQL. El objetivo es identificar patrones de ventas, productos más rentables y posibles ineficiencias en la gestión de inventario.

El dataset utilizado contiene información sobre productos, ventas, precios históricos e inventario.

---

## 🎯 Objetivos

* Analizar el comportamiento de ventas
* Identificar los productos más vendidos
* Calcular ingresos por producto
* Evaluar tendencias de ventas en el tiempo
* Detectar problemas de inventario

---

## 🗂️ Dataset

El dataset incluye las siguientes tablas:

* **PRODUCTOS**: información de productos
* **FACTURA**: registros de ventas (fechas)
* **FACT_PROD**: detalle de productos vendidos
* **PRECIO**: historial de precios
* **STOCK**: inventario disponible

---

## 🛠️ Herramientas utilizadas

* SQL (SQLite)
* DB Browser for SQLite

---

## 📈 Análisis realizado

### 🔹 1. Productos más vendidos

```sql
SELECT p.Nombre,
       SUM(fp.Cantidad) AS total_vendido
FROM FACT_PROD fp
JOIN PRODUCTOS p ON fp.producto_id = p.id
GROUP BY p.Nombre
ORDER BY total_vendido DESC;
```

---

### 🔹 2. Ingresos por producto

```sql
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
```

---

### 🔹 3. Ventas por mes

```sql
SELECT strftime('%Y-%m', f.Fecha) AS mes,
       SUM(fp.Cantidad) AS total_ventas
FROM FACTURA f
JOIN FACT_PROD fp ON f.id = fp.factura_id
GROUP BY mes
ORDER BY mes;
```

---

### 🔹 4. Análisis de inventario

```sql
SELECT p.Nombre,
       SUM(fp.Cantidad) AS vendidos,
       s.Cantidad AS stock
FROM PRODUCTOS p
JOIN FACT_PROD fp ON p.id = fp.producto_id
JOIN STOCK s ON p.id = s.Product_id
GROUP BY p.Nombre, s.Cantidad
ORDER BY vendidos DESC;
```

---

## 📊 Insights principales

* Las ventas mensuales se mantienen relativamente estables, sin una tendencia clara de crecimiento o decrecimiento.
* Se identificaron productos con alto desempeño en ingresos, liderados por categorías específicas.
* Se detectaron productos con baja rotación y alto inventario, como:

  * MaxPro Fitness Band
  * EcoFlex Water Bottle

---

## 💡 Conclusiones

* El negocio presenta un comportamiento estable, sin crecimiento significativo en el tiempo.
* Existe oportunidad de optimizar la gestión de inventario.
* Se recomienda implementar estrategias para mejorar la rotación de productos con baja demanda.

---

## 🚀 Próximos pasos

* Crear dashboard en Power BI
* Analizar segmentación de clientes
* Optimizar pricing strategy

---

## 👤 Autor

Proyecto realizado como práctica de análisis de datos para portafolio profesional.
