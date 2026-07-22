/*
## Exercice 6

Créer une table :

```text
animals
```

avec :

- id
- name
- species
- weight
- birth_date
- vaccinated
*/

CREATE TABLE animals(
    id SERIAL PRIMARY KEY,
    name VARCHAR(60) NOT NULL,
    species VARCHAR(80) NOT NULL,
    weight NUMERIC(6,2) NOT NULL,
    birth_date DATE,
    vaccinated BOOLEAN NOT NULL DEFAULT FALSE
);