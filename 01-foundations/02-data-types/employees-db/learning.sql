/*
## Exercice 3

Créer une table :

```text
employees
```

avec :

- id
- firstname
- lastname
- salary
- hire_date
- is_active
*/

CREATE TABLE employees(
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(80) NOT NULL,
    lastname VARCHAR(80) NOT NULL,
    salary NUMERIC(10,2) NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN
);


-- Modification de is_active en BOOLEAN DEFAULT TRUE et ajout de NOT NULL

ALTER TABLE employees
ALTER COLUMN is_active SET DEFAULT TRUE;

-- NOT NULL
ALTER TABLE employees
ALTER COLUMN is_active SET NOT NULL;