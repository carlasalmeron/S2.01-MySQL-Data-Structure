DROP DATABASE IF EXISTS pizzeria;
CREATE DATABASE pizzeria;
USE pizzeria;

CREATE TABLE province (
	province_id			INT PRIMARY KEY AUTO_INCREMENT,
    name				VARCHAR(45)
    );

CREATE TABLE location (
	location_id			INT PRIMARY KEY AUTO_INCREMENT,
	name				VARCHAR(45) NOT NULL,
    province_id			INT NOT NULL,
    FOREIGN KEY (province_id) REFERENCES province (province_id)
	);

CREATE TABLE customer (
	customer_id			INT PRIMARY KEY AUTO_INCREMENT,
    name 				VARCHAR(45),
    surname				VARCHAR(45),
    address				VARCHAR(45),
    zip_code			VARCHAR(10),
    phone				VARCHAR (15), 
    location_id 		INT NOT NULL, 
    province_id			INT NOT NULL,
    FOREIGN KEY (location_id) REFERENCES location (location_id),
    FOREIGN KEY (province_id) REFERENCES province (province_id)
    );

CREATE TABLE store (
	store_id			INT PRIMARY KEY AUTO_INCREMENT,
    address 			VARCHAR(100),
    zip_code	 		VARCHAR(10),
    location_id 		INT,
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);

CREATE TABLE worker (
	worker_id			INT PRIMARY KEY AUTO_INCREMENT,
    name				VARCHAR(45),
    surname				VARCHAR(45),
    nif					VARCHAR(45),
    phone				VARCHAR(15),
    worker_type			ENUM('cocinero', 'delivery'),
    store_id			INT,
    FOREIGN KEY (store_id) REFERENCES store (store_id)
    );

CREATE TABLE category_pizza (
	category_pizza_id 	INT PRIMARY KEY AUTO_INCREMENT,
	name_pizza			VARCHAR(45)
);

CREATE TABLE product (
	product_id			INT PRIMARY KEY AUTO_INCREMENT,
    name				VARCHAR(45),
    description			TEXT,
    imagen				VARCHAR(255),
    price				DECIMAL (6,2),
    type_product		ENUM('hamburger', 'pizza', 'drink'),
    category_pizza_id	INT,
    FOREIGN KEY (category_pizza_id) REFERENCES category_pizza (category_pizza_id)
    );

CREATE TABLE customer_order (
	customer_order_id	INT PRIMARY KEY AUTO_INCREMENT,
    date_order			DATETIME,
    type_order			ENUM('on site', 'delivery'),
    total_order			DECIMAL(6,2),
    customer_id			INT NOT NULL,
    store_id			INT NOT NULL,
    delivery_id			INT,
    delivery_date		DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customer (customer_id),
    FOREIGN KEY (store_id) REFERENCES store (store_id),
    FOREIGN KEY (delivery_id) REFERENCES worker (worker_id)
);

CREATE TABLE product_order (
	customer_order_id 	INT,
    product_id 			INT,
    quantity 			INT,
    PRIMARY KEY (customer_order_id, product_id),
    FOREIGN KEY (customer_order_id) REFERENCES customer_order(customer_order_id),
    FOREIGN KEY (product_id) REFERENCES product(product_id)
    );