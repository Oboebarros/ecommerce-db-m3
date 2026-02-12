USE ecommerce_db;

-- 1. Búsqueda de productos por nombre y categoría
SELECT p.name, c.name AS categoria 
FROM products p 
JOIN categories c ON p.category_id = c.id 
WHERE p.name LIKE '%Laptop%' OR c.name = 'Electrónica';

-- 2. Ventas por mes y por categoría
SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS mes, c.name AS categoria, SUM(oi.quantity * oi.unit_price) AS total_vendido
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id
JOIN categories c ON p.category_id = c.id
GROUP BY mes, categoria;

-- 3. Ticket promedio en un rango de fechas
SELECT AVG(total_amount) AS ticket_promedio 
FROM orders 
WHERE order_date BETWEEN '2026-01-01' AND '2026-12-31';

-- 4. Stock bajo (umbral de 5 unidades)
SELECT name, stock FROM products WHERE stock <= 5;

-- 5. Clientes frecuentes (≥ 1 órdenes)
SELECT c.first_name, COUNT(o.id) AS total_pedidos
FROM customers c
JOIN orders o ON c.id = o.customer_id
GROUP BY c.id
HAVING total_pedidos >= 1;

-- 6. Productos sin venta
SELECT p.name AS producto_sin_ventas
FROM products p
LEFT JOIN order_items oi ON p.id = oi.product_id
WHERE oi.id IS NULL;

-- ==========================================================
-- TRANSACCIÓN: Crear orden, insertar ítems y descontar stock
-- ==========================================================

SELECT name, stock FROM products WHERE id = 4;


START TRANSACTION;

-- A. Crear la orden
INSERT INTO orders (customer_id, total_amount) VALUES (3, 70.00);
SET @nueva_orden = LAST_INSERT_ID();

-- B. Insertar ítems
INSERT INTO order_items (order_id, product_id, quantity, unit_price) 
VALUES (@nueva_orden, 4, 2, 35.00);

-- C. Descontar existencias
UPDATE products SET stock = stock - 2 WHERE id = 4;

-- D. Si el stock fuera insuficiente, el CHECK de la tabla fallaría y haría ROLLBACK.
-- Si todo está bien, confirmamos:
COMMIT;