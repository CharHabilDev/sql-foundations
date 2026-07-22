/*
## Exercice 5

Créer une table :

```text
bank_accounts
```

avec :

- id
- owner_name
- balance
- opened_at
- is_blocked
*/

CREATE TABLE bank_accounts(
    id SERIAL PRIMARY KEY,
    owner_name VARCHAR(150) NOT NULL,
    balance NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    opened_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_blocked BOOLEAN DEFAULT FALSE
);

