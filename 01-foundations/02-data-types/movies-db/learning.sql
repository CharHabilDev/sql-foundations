/*
## Exercice 4

Créer une table :

```text
movies
```

avec :

- id
- title
- duration_minutes
- release_date
- rating
- description
*/

CREATE TABLE movies(
    id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL UNIQUE,
    duration_minutes SMALLINT NOT NULL,
    release_date DATE,
    rating NUMERIC(3,1),
    description TEXT
);
