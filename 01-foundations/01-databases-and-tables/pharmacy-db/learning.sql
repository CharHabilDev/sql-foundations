-- Database: pharmacy_db

-- DROP DATABASE IF EXISTS pharmacy_db;

CREATE DATABASE pharmacy_db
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
Contexte :

Une pharmacie souhaite stocker :

- les médicaments ;
- les fournisseurs ;
- les catégories.

Crée uniquement les tables.
*/


-- TABLE medicines
CREATE TABLE medicines(
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	description TEXT,
	price NUMERIC(6,2) NOT NULL,
	stock INT DEFAULT 0,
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



/*
## Exercice 6 - Corriger un schéma

Imagine que tu as créé :

```text
medicines
```

puis que tu réalises qu'il manque :

```text
expiration_date
```

Modifie la table sans la supprimer.
*/


-- TABLE medicines
ALTER TABLE medicines
ADD COLUMN expiration_date DATE;






/*
## Exercice 7 - Suppression

Créer :

```text
test_table
```

puis :

- supprimer la table ;
- la recréer.

Objectif : comprendre `DROP TABLE`.

*/


-- TABLE test_table
CREATE TABLE test_table(
	id SERIAL PRIMARY KEY,
	name VARCHAR(50)
);

SELECT * FROM test_table;

-- Suppression de la table test_table
DROP TABLE test_table;


-- TABLE test_table
CREATE TABLE test_table(
	id SERIAL PRIMARY KEY,
	name VARCHAR(50)
);

SELECT * FROM medicines;
SELECT * FROM categories;
SELECT * FROM suppliers;

SELECT * FROM test_table;








