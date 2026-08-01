-- DATABASE company_db
-- CREATE DATABASE company_db;

-- Table employees

CREATE TABLE employees(
    id SERIAL,

    firstname VARCHAR(80) NOT NULL,

    lastname VARCHAR(80) NOT NULL,

    position VARCHAR(100) NOT NULL,

    manager_id INT,

    CONSTRAINT pk_employees
        PRIMARY KEY (id),
    
    CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_id)
        REFERENCES employees(id)
);