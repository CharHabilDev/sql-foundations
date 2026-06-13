-- TABLE medicines
CREATE TABLE medicines(
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT,
	price NUMERIC(6,2) NOT NULL,
	stock INT DEFAULT 0,
    expiration_date DATE,
	category_id INT,
	supplier_id INT
);


-- TABLE categories
CREATE TABLE categories(
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT
);


-- TABLE suppliers
CREATE TABLE suppliers(
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	address VARCHAR(150) NOT NULL,
	email VARCHAR(150) NOT NULL UNIQUE,
	phone VARCHAR(20) UNIQUE,
	country VARCHAR(50)
);