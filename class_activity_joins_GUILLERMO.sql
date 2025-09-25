USE w3schools;

-- 1. Contar el número de clientes que tienen pedidos en estado 'Shipped'
SELECT COUNT(DISTINCT customer_id) AS clientes_con_envios
FROM orders
WHERE status = 'Shipped';

-- 2. Mostrar los clientes, sus pedidos y el empleado que gestionó el pedido
SELECT c.customer_name, o.order_id, o.status, e.first_name, e.last_name
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN employees e ON o.employee_id = e.employee_id;

-- 3. Obtener los clientes que han realizado más de 3 pedidos
SELECT c.customer_name, COUNT(o.order_id) AS total_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) > 3;

-- 4. Obtener el número total de pedidos por cliente
SELECT c.customer_name, COUNT(o.order_id) AS total_pedidos
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_pedidos DESC;

USE AppleDB;

-- 1. Subquery: Obtener los nombres de los clientes que han realizado al menos una venta
SELECT nombre
FROM clientes
WHERE cliente_id IN (
    SELECT DISTINCT cliente_id
    FROM ventas
);

-- 2. Subquery en la Cláusula FROM: Obtener el total de compras por cliente y producto en el último mes (ejemplo: octubre 2024)
SELECT cliente_id, producto_id, SUM(cantidad) AS total_compras
FROM (
    SELECT *
    FROM ventas
    WHERE fecha_venta BETWEEN '2024-10-01' AND '2024-10-31'
) AS ventas_mes
GROUP BY cliente_id, producto_id;

-- 3. Subquery en la Cláusula WHERE: Obtener clientes que compraron productos de Electrónica
SELECT nombre
FROM clientes
WHERE cliente_id IN (
    SELECT DISTINCT v.cliente_id
    FROM ventas v
    JOIN productos p ON v.producto_id = p.producto_id
    WHERE p.categoria = 'Electrónica'
);

-- 4. Con 1 JOIN: Mostrar los cliente_id que tienen ventas
SELECT DISTINCT c.cliente_id
FROM clientes c
JOIN ventas v ON c.cliente_id = v.cliente_id;

-- 5. Con 2 JOINs: Mostrar el nombre del cliente y el producto comprado
SELECT DISTINCT c.nombre, p.nombre_producto
FROM clientes c
JOIN ventas v ON c.cliente_id = v.cliente_id
JOIN productos p ON v.producto_id = p.producto_id;

-- 6. Con Subquery (otra forma de obtener clientes con ventas)
SELECT nombre
FROM clientes
WHERE cliente_id IN (
    SELECT cliente_id
    FROM ventas
);

-- 7. Subquery para obtener el precio promedio de productos vendidos
SELECT AVG(precio) AS precio_promedio
FROM productos
WHERE producto_id IN (
    SELECT DISTINCT producto_id
    FROM ventas
);

