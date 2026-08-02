-- Table categories
CREATE TABLE categories(
    id SERIAL,

    name VARCHAR(100) NOT NULL,

    description TEXT,

    CONSTRAINT pk_categories
        PRIMARY KEY (id)
);


-- Table suppliers
CREATE TABLE suppliers(
    id SERIAL,

    name VARCHAR(100) NOT NULL,

    phone_number VARCHAR(20) NOT NULL,

    email VARCHAR(100) NOT NULL,

    address VARCHAR(100) NOT NULL,

    CONSTRAINT pk_suppliers
        PRIMARY KEY (id),

    CONSTRAINT uq_suppliers_phone_number
        UNIQUE (phone_number),
    
    CONSTRAINT uq_suppliers_email
        UNIQUE (email)
);


-- Table medicines
CREATE TABLE medicines(
    id SERIAL,

    name VARCHAR(100) NOT NULL,

    dosage VARCHAR(50) NOT NULL,

    price NUMERIC(8,2) NOT NULL DEFAULT 0,

    stock SMALLINT NOT NULL DEFAULT 0,

    expiration_date DATE NOT NULL,

    category_id INT NOT NULL,

    supplier_id INT NOT NULL,

    CONSTRAINT pk_medicines
        PRIMARY KEY (id),
    
    CONSTRAINT ck_medicines_price
        CHECK (price >= 0),

    CONSTRAINT ck_medicines_stock
        CHECK (stock >= 0),

    CONSTRAINT fk_medicines_category
        FOREIGN KEY (category_id)
        REFERENCES categories(id),
    
    CONSTRAINT fk_medicines_supplier
        FOREIGN KEY (supplier_id)
        REFERENCES suppliers(id)
);