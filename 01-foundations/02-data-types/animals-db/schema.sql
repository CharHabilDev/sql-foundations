-- Table animals
CREATE TABLE animals(
    id SERIAL PRIMARY KEY,
    name VARCHAR(60) NOT NULL,
    species VARCHAR(80) NOT NULL,
    weight NUMERIC(6,2) NOT NULL,
    birth_date DATE,
    vaccinated BOOLEAN NOT NULL DEFAULT FALSE
);