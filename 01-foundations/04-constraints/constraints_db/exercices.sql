/*
## Exercice 1 - PRIMARY KEY

Créer une table `categories` contenant :

- id
- name

Contraintes :

- `id` est la clé primaire.
- `name` est obligatoire.
*/

CREATE TABLE categories(
    id SERIAL PRIMARY KEY,
    name VARCHAR(40) NOT NULL
);


/*
## Exercice 2 - UNIQUE

Créer une table `users` contenant :

- id
- username
- email
- created_at

Contraintes :

- `username` doit être unique.
- `email` doit être unique.
- `created_at` possède une valeur par défaut.
*/

CREATE TABLE users(
    id SERIAL PRIMARY KEY,
    username VARCHAR(80) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


/*
## Exercice 3 - NOT NULL

Créer une table `books`.

Colonnes :

- id
- title
- author
- publication_date

Contraintes :

- le titre est obligatoire ;
- l'auteur est obligatoire.
*/

CREATE TABLE books(
    id SERIAL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100) NOT NULL,
    publication_date DATE
);


/*
## Exercice 4 - DEFAULT

Créer une table `tasks`.

Colonnes :

- id
- title
- completed
- created_at

Contraintes :

- `completed` vaut `FALSE` par défaut ;
- `created_at` prend automatiquement la date et l'heure actuelles.
*/

CREATE TABLE tasks(
    id SERIAL PRIMARY KEY,
    title VARCHAR(80) NOT NULL,
    completed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);


/*
## Exercice 5 - CHECK

Créer une table `products`.

Colonnes :

- id
- name
- price
- stock

Contraintes :

- le prix doit être supérieur à 0 ;
- le stock doit être supérieur ou égal à 0.

Tester plusieurs insertions invalides.
*/

CREATE TABLE products(
    id SERIAL PRIMARY KEY,
    name VARCHAR(80) NOT NULL,
    price NUMERIC(6,2) NOT NULL CHECK (price > 0),
    stock SMALLINT NOT NULL DEFAULT 0 CHECK (stock >= 0)
);


/*
## Exercice 6 - Plusieurs contraintes

Créer une table `employees`.

Colonnes :

- id
- firstname
- lastname
- email
- salary
- is_active

Contraintes :

- PRIMARY KEY
- NOT NULL
- UNIQUE
- DEFAULT
- CHECK
*/

CREATE TABLE employees(
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(80) NOT NULL,
    lastname VARCHAR(80) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    salary NUMERIC(10,2) NOT NULL CHECK (salary > 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);


/*
## Exercice 8 - Introduction aux FOREIGN KEY

Créer deux tables :

- departments
- employees 

Chaque employé appartient à un département.

Ajouter une clé étrangère reliant les deux tables.

Tester :

- une insertion valide ;
- une insertion avec un département inexistant.

Observer l'erreur retournée par PostgreSQL.
*/

-- Création de la table departments
CREATE TABLE departments(
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100)
);

-- la tables employees existe déjà

-- ajout de la colonne department_id et de la contraintes
ALTER TABLE employees
ADD COLUMN department_id INT
REFERENCES departments(id);


