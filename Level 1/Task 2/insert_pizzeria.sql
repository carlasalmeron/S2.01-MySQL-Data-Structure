USE pizzeria;

INSERT INTO province (name) 
VALUES	('Barcelona'),
		('Madrid'),
		('Valencia');

INSERT INTO location (name, province_id) 
VALUES	('Barcelona', 1),
		('Hospitalet', 1),
		('Madrid Centro', 2),
		('Valencia Centro', 3);

INSERT INTO customer (name, surname, address, zip_code, phone, location_id, province_id) 
VALUES	('Carlos', 'Ruiz Gomez', 'Calle Sol 12', '08001', '600111222', 1, 1),
		('Laura', 'Martinez Diaz', 'Av Diagonal 55', '08002', '600333444', 2, 1),
		('Pedro', 'Sanchez Lopez', 'Gran Via 99', '28001', '611222333', 3, 2);

INSERT INTO store (address, zip_code, location_id) 
VALUES	('Calle Pizza 10', '08010', 1),
		('Avenida Burger 22', '28010', 3);

INSERT INTO worker (name, surname, nif, phone, worker_type, store_id) 
VALUES	('Ana', 'Lopez Ruiz', '12345678A', '600000111', 'cocinero', 1),
		('David', 'Martin Perez', '87654321B', '600000222', 'delivery', 1),
		('Sofia', 'Gil Torres', '45678912C', '600000333', 'delivery', 2);

INSERT INTO category_pizza (name_pizza) 
VALUES	('Classic'),
		('Premium'),
		('Vegan');

INSERT INTO product (name, description, imagen, price, type_product, category_pizza_id) 
VALUES	('Pizza Margarita', 'Tomate y queso', 'margarita.jpg', 8.50, 'pizza', 1),
		('Pizza Trufa', 'Trufa negra y mozzarella', 'trufa.jpg', 14.00, 'pizza', 2),
		('Hamburguesa BBQ', 'Carne y salsa BBQ', 'bbq.jpg', 9.50, 'hamburger', NULL),
		('Coca Cola', 'Refresco', 'cocacola.jpg', 2.50, 'drink', NULL);

INSERT INTO customer_order (date_order, type_order, total_order, customer_id, store_id, delivery_id, delivery_date) 
VALUES	(NOW(),'delivery', 17.00, 1, 1, 2, NOW()),
		(NOW(),'on site', 9.50, 2, 1, NULL, NULL),
		(NOW(), 'delivery', 16.50, 3, 2, 3, NOW());

INSERT INTO product_order (customer_order_id, product_id, quantity) VALUES
(1, 1, 2),
(2, 3, 1),
(3, 2, 1),
(3, 4, 1);
