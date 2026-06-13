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





/*
## Exercice 4 - Modifier une table

À partir d'une table existante :

- ajouter une colonne ;
- renommer une colonne ;
- supprimer une colonne.

Tu découvriras alors `ALTER TABLE`.
*/



-- TABLE books
-- Ajout des colonnes published_year, genre et pages

ALTER TABLE books
ADD COLUMN published_year INT,
ADD COLUMN genre VARCHAR(40),
ADD COLUMN pages INT;


/* Modification des types de données des 
colonnes title et author*/
ALTER TABLE books
ALTER COLUMN title TYPE VARCHAR(100),
ALTER COLUMN author TYPE VARCHAR(80);


/* Modification des contraintes des 
colonnes title et author*/
ALTER TABLE books
ALTER COLUMN title SET NOT NULL,
ALTER COLUMN author SET NOT NULL;



-- TABLE students
/*modification du type des colonnes firstname, 
lastname, email et created_at*/

ALTER TABLE students
ALTER COLUMN firstname TYPE VARCHAR(100),
ALTER COLUMN lastname TYPE VARCHAR(100),
ALTER COLUMN email TYPE VARCHAR(150),
ALTER COLUMN created_at TYPE TIMESTAMP;


/*modification des contraintes des colonnes 
firstname, lastname, email et created_at*/

ALTER TABLE students
ALTER COLUMN firstname SET NOT NULL,
ALTER COLUMN lastname SET NOT NULL,
ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;




-- TABLE teachers
/*modification du type des colonnes firstname, 
lastname, email et departement*/
ALTER TABLE teachers
ALTER COLUMN firstname TYPE VARCHAR(100),
ALTER COLUMN lastname TYPE VARCHAR(100),
ALTER COLUMN email TYPE VARCHAR(150);


/*modification des contraintes de la colonne hire_date*/
ALTER TABLE teachers
ALTER COLUMN hire_date SET DEFAULT CURRENT_TIMESTAMP

-- Renommer la colonne departement en department
ALTER TABLE teachers
RENAME COLUMN departement TO department

-- Modification du type de department
ALTER TABLE teachers
ALTER COLUMN department TYPE VARCHAR(100)



-- TABLE courses
/*modification des contraintes de la colonne created_at*/
ALTER TABLE courses
ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP


-- TABLE books
-- Suppression de la colonne pages
ALTER TABLE books
DROP COLUMN pages


SELECT * FROM books
SELECT * FROM students
SELECT * FROM teachers
SELECT * FROM courses

