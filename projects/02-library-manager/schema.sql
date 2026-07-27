-- Table authors
CREATE TABLE authors(
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(100) NOT NULL,
    lastname VARCHAR(100) NOT NULL,
    birth_date DATE NOT NULL
);


-- Table books
CREATE TABLE books(
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    isbn VARCHAR(17) UNIQUE,
    publication_date DATE,
    quantity SMALLINT DEFAULT 1 CHECK (quantity >= 0),
    author_id INT NOT NULL REFERENCES authors(id)
);


-- Table borrowers
CREATE TABLE borrowers(
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(100) NOT NULL,
    lastname VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    birth_date DATE NOT NULL
);


-- Table loans
CREATE TABLE loans(
    id SERIAL PRIMARY KEY,
    borrower_id INT NOT NULL REFERENCES borrowers(id),
    book_id INT NOT NULL REFERENCES books(id),
    borrowed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expected_return_date DATE NOT NULL DEFAULT NOW() + INTERVAL '15 days',
    returned_at DATE
);
