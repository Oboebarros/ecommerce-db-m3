USE ecommerce_db;

-- Categorías
INSERT INTO categories (name) VALUES ('Electrónica'), ('Ropa'), ('Hogar');

-- Clientes
INSERT INTO customers (first_name, last_name, email) VALUES 
('Ana', 'Soto', 'ana@email.com'),
('Diego', 'Lagos', 'diego@email.com'),
('Carla', 'Pinto', 'carla@email.com');

-- Productos
INSERT INTO products (category_id, name, price, stock) VALUES 
(1, 'Laptop', 1200.00, 10),
(1, 'Mouse', 25.00, 50),
(2, 'Camiseta', 15.00, 5),
(3, 'Lámpara', 35.00, 2),
(1, 'Teclado', 80.00, 0); -- Sin stock

-- Órdenes y Detalles 
INSERT INTO orders (customer_id, total_amount, order_date) VALUES (1, 1225.00, '2026-01-15 10:00:00');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (1, 1, 1, 1200.00), (1, 2, 1, 25.00);

INSERT INTO orders (customer_id, total_amount, order_date) VALUES (2, 30.00, '2026-02-01 12:00:00');
INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES (2, 3, 2, 15.00);