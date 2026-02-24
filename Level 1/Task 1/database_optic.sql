DROP DATABASE IF EXISTS optica_culdampolla;
CREATE DATABASE optica_culdampolla;
USE optica_culdampolla;

CREATE TABLE address
(
    address_id 			INT PRIMARY KEY AUTO_INCREMENT,
    street     			VARCHAR(20) NOT NULL,
    street_number     	INT NOT NULL,
    floor      			VARCHAR(20),
    door       			VARCHAR(10),
    city       			VARCHAR(20) NOT NULL,
    zip_code   			VARCHAR(5) NOT NULL,
    country    			VARCHAR(30) NOT NULL
);

CREATE TABLE supplier (
	supplier_id  		INT PRIMARY KEY AUTO_INCREMENT,
    name         		VARCHAR(50) NOT NULL,
    phone_number		BIGINT NOT NULL,
    fax_number  		BIGINT,
    nif          		VARCHAR(10) NOT NULL,
    address_id   		INT NOT NULL,
    FOREIGN KEY (address_id) REFERENCES address (address_id)
);

CREATE TABLE brand (
    brand_id    		INT PRIMARY KEY AUTO_INCREMENT,
    supplier_id 		INT NOT NULL,
    name        		VARCHAR (50) NOT NULL,
    FOREIGN KEY (supplier_id) REFERENCES supplier (supplier_id)
);

CREATE TABLE glasses (
	glasses_id 			INT PRIMARY KEY AUTO_INCREMENT,
    graduation_left		DECIMAL (4, 2),
    graduation_rigth 	DECIMAL (4, 2),
    frame_type			ENUM ('floating', 'plastic', 'metal') NOT NULL,
    frame_color			VARCHAR (30),
    glass_right_color	VARCHAR (20) NOT NULL,
    glass_left_color	VARCHAR (20) NOT NULL,
    price				DECIMAL (5,2) NOT NULL,
    brand_id 			INT NOT NULL,
    FOREIGN KEY (brand_id) REFERENCES brand (brand_id)
    );
    
CREATE TABLE clients (
	clients_id 			INT PRIMARY KEY AUTO_INCREMENT,
    name				VARCHAR (50),
    phone_number		BIGINT NOT NULL,
    fax_number			BIGINT NOT NULL,
    email				VARCHAR (50),
    registration_date	DATETIME NOT NULL,
    clients_recomendation_id INT,
    address_id 			INT NOT NULL,
    FOREIGN KEY (address_id) REFERENCES address (address_id),
    FOREIGN KEY (clients_recomendation_id) REFERENCES clients (clients_id)
    );
    
CREATE TABLE worker (
	worker_id			INT PRIMARY KEY AUTO_INCREMENT,
    name				VARCHAR (50) NOT NULL
);
    
CREATE TABLE sale (
	sale_id 			INT PRIMARY KEY AUTO_INCREMENT,
	sale_date			DATETIME,
    clients_id			INT NOT NULL,
	glasses_id			INT NOT NULL,
	worker_id			INT NOT NULL,
    quantity_sale		INT NOT NULL,
	FOREIGN KEY (clients_id) REFERENCES clients (clients_id),
    FOREIGN KEY (glasses_id) REFERENCES glasses (glasses_id),
    FOREIGN KEY (worker_id) REFERENCES worker (worker_id)		
);