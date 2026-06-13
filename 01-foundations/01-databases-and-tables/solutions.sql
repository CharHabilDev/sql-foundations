-- Database: library_db

-- DROP DATABASE IF EXISTS library_db;

CREATE DATABASE library_db
    WITH
    OWNER = postgres
    ENCODING = 'UTF8'
    LC_COLLATE = 'French_France.1252'
    LC_CTYPE = 'French_France.1252'
    LOCALE_PROVIDER = 'libc'
    TABLESPACE = pg_default
    CONNECTION LIMIT = -1
    IS_TEMPLATE = False;



/*
## Exercice 2 - Créer une table simple

Dans `library_db`, crée une table :

```text
books
```

avec les colonnes :

- id
- title
- author
*/

CREATE TABLE IF NOT EXISTS books(
	id SERIAL PRIMARY KEY,
	title VARCHAR(40),
	author VARCHAR(30)
)

SELECT * FROM books


/*
## Exercice 3 - Créer plusieurs tables

Crée les tables :

```text
students
courses
teachers
```

et les colonnes pertinentes.

L'objectif est d'apprendre à traduire un besoin métier en structure de table.
*/



-- table students
CREATE TABLE students(
	id SERIAL PRIMARY KEY,
	firstname VARCHAR(30),
	lastname VARCHAR(30) NOT NULL,
	email VARCHAR(50) UNIQUE NOT NULL,
	birth_date DATE,
	created_at DATE DEFAULT CURRENT_DATE
)

SELECT * FROM students

INSERT INTO students (firstname, lastname, email, birth_date)
VALUES
('Char-Habil', 'ISSOTINA', 'charhabil.random@gmail.com','2005-01-14')


-- table teachers
CREATE TABLE teachers(
	id SERIAL PRIMARY KEY,
	firstname VARCHAR(30) NOT NULL,
	lastname VARCHAR(30) NOT NULL,
	email VARCHAR(50) NOT NULL UNIQUE,
	hire_date TIMESTAMP DEFAULT CURRENT_DATE,
	departement VARCHAR(30)
)

SELECT * FROM teachers


-- table courses
CREATE TABLE courses (
	id SERIAL PRIMARY KEY,
	title VARCHAR(100) NOT NULL,
	description TEXT,
	teacher_id INT REFERENCES teachers(id),
	credits INT,
	created_at TIMESTAMP DEFAULT CURRENT_DATE
)


SELECT * FROM courses
