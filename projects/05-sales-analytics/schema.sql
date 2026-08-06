-- Table customers
CREATE TABLE customers(
    id SERIAL,

    firstname VARCHAR(100) NOT NULL,

    lastname VARCHAR(100) NOT NULL,

    email VARCHAR(150) NOT NULL,

    city VARCHAR(50),

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT pk_customers
        PRIMARY KEY (id),

    CONSTRAINT uq_customers_email
        UNIQUE (email)    
);


-- Table categories
CREATE TABLE categories(
    id SERIAL,

    name VARCHAR(100) NOT NULL,

    description TEXT,

    CONSTRAINT pk_categories
        PRIMARY KEY (id),

    CONSTRAINT uq_categories_name
    UNIQUE (name)
);


-- Table products
CREATE TABLE products(
    id SERIAL,

    name VARCHAR(100) NOT NULL,

    price NUMERIC(8,2) NOT NULL,

    stock SMALLINT NOT NULL,

    category_id INT NOT NULL,

    CONSTRAINT pk_products
        PRIMARY KEY (id),
    
    CONSTRAINT ck_products_price
        CHECK (price >= 0),

    CONSTRAINT ck_products_stock
        CHECK (stock >= 0),

    CONSTRAINT fk_products_category_id
        FOREIGN KEY (category_id)
        REFERENCES categories(id)
);


-- Table orders
CREATE TABLE orders(
    id SERIAL,

    customer_id INT NOT NULL,

    ordered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    status VARCHAR(20),

    CONSTRAINT pk_orders    
        PRIMARY KEY (id),

    CONSTRAINT fk_orders_customer_id
        FOREIGN KEY (customer_id)
        REFERENCES customers(id),

    CONSTRAINT ck_orders_status
        CHECK (status IN ('Pending', 'Completed', 'Cancelled'))
);


-- Table order_items
CREATE TABLE order_items(
    id SERIAL,

    order_id INT NOT NULL,

    product_id INT NOT NULL,

    quantity SMALLINT NOT NULL,

    unit_price NUMERIC(8, 2) NOT NULL,

    CONSTRAINT pk_order_items
        PRIMARY KEY (id),
    
    CONSTRAINT fk_order_items_order_id
        FOREIGN KEY (order_id)
        REFERENCES orders(id),

    CONSTRAINT fk_order_items_product_id
        FOREIGN KEY (product_id)
        REFERENCES products(id),

    CONSTRAINT ck_order_items_quantity
        CHECK (quantity > 0),
    
    CONSTRAINT ck_order_items_unit_price
        CHECK (unit_price >= 0),

    CONSTRAINT uq_order_product
        UNIQUE(order_id, product_id)
);