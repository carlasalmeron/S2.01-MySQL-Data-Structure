USE optica_culdampolla;

INSERT INTO address (street, street_number, floor, door, city, zip_code, country) 
VALUES	('Gran Via', 123, '2', 'A', 'Barcelona', '08001', 'España'),
		('Diagonal', 456, '5', 'B', 'Barcelona', '08002', 'España'),
		('Aragon', 78, NULL, NULL, 'Valencia', '46001', 'España'),
		('Mayor', 12, '1', 'C', 'Madrid', '28001', 'España'),
		('Sol', 9, NULL, NULL, 'Sevilla', '41001', 'España');

INSERT INTO supplier (name, phone_number, fax_number, nif, address_id) 
VALUES	('VisionTech', 934567890, 934567891, 'A12345678', 1),
		('OptiWorld', 912345678, 912345679, 'B87654321', 2),
		('LensPro', 963456789, NULL, 'C45678912', 3);

INSERT INTO brand (supplier_id, name) 
VALUES	(1, 'RayLux'),
		(1, 'VisionMax'),
		(2, 'ClearView'),
		(3, 'SunOptic');

INSERT INTO glasses (graduation_left, graduation_rigth, frame_type, frame_color, glass_right_color, glass_left_color, price, brand_id)
VALUES	(-1.25, -1.00, 'metal', 'black', 'transparent', 'transparent', 120.50, 1),
		(-2.00, -2.25, 'plastic', 'blue', 'transparent', 'transparent', 89.99, 2),
		(0.00, 0.00, 'floating', 'silver', 'gray', 'gray', 150.00, 3),
		(-0.75, -1.50, 'metal', 'gold', 'brown', 'brown', 210.75, 4);
        
INSERT INTO clients (name, phone_number, fax_number, email, registration_date, address_id, clients_recomendation_id)
VALUES	('Carlos Ruiz', 600111222, 934000111, 'carlos@email.com', '2025-01-15', 4, NULL),
		('Laura Perez', 600333444, 934000222, 'laura@email.com', '2025-05-08', 5, 1),
		('Miguel Torres', 600555666, 934000333, 'miguel@email.com', '2026-01-01', 1, 1);

INSERT INTO worker (name) 
VALUES	('Ana Lopez'),
		('David Martin'),
		('Sofia Gil');

INSERT INTO sale (sale_date, clients_id, glasses_id, worker_id, quantity_sale) 
VALUES	('2025-03-01', 1, 1, 2, 1),
		('2025-05-08', 2, 3, 1, 2),
		('2025-10-02', 3, 2, 3, 1);