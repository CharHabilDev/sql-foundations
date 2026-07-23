-- Table categories
CREATE TABLE categories(
    id SERIAL PRIMARY KEY,
    name VARCHAR(40) NOT NULL
);


-- Table users
CREATE TABLE users(
    id SERIAL PRIMARY KEY,
    username VARCHAR(80) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


-- Table books
CREATE TABLE books(
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    publication_date DATE
);


-- Table tasks
CREATE TABLE tasks(
    id SERIAL PRIMARY KEY,
    title VARCHAR(80) NOT NULL,
    completed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


-- Table products
CREATE TABLE products(
    id SERIAL PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    price NUMERIC(6,2) NOT NULL CHECK (price > 0),
    stock SMALLINT NOT NULL DEFAULT 0 CHECK (stock >= 0)
);


-- Table departments
CREATE TABLE departments(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);


-- Table employees
CREATE TABLE employees(
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(80) NOT NULL,
    lastname VARCHAR(80) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    salary NUMERIC(10,2) NOT NULL CHECK (salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    department_id INT REFERENCES departments(id)
);