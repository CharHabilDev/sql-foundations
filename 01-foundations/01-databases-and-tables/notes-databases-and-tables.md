# Notes - Databases & Tables

## Créer une base de données

```sql
CREATE DATABASE database_name;
```

---

## Créer une table

```sql
CREATE TABLE examples (
    id SERIAL PRIMARY KEY,
    firstname VARCHAR(40) NOT NULL
);
```

---

# Modifier une table (ALTER TABLE)

## Ajouter une colonne

```sql
ALTER TABLE examples
ADD COLUMN lastname VARCHAR(40);
```

---

## Modifier le type d'une colonne

```sql
ALTER TABLE examples
ALTER COLUMN firstname TYPE VARCHAR(100);
```

---

## Modifier les contraintes

### Ajouter NOT NULL

```sql
ALTER TABLE examples
ALTER COLUMN firstname SET NOT NULL;
```

### Supprimer NOT NULL

```sql
ALTER TABLE examples
ALTER COLUMN firstname DROP NOT NULL;
```

### Modifier une valeur par défaut

```sql
ALTER TABLE examples
ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
```

### Supprimer une valeur par défaut

```sql
ALTER TABLE examples
ALTER COLUMN created_at DROP DEFAULT;
```

---

## Renommer

### Renommer une table

```sql
ALTER TABLE old_name
RENAME TO new_name;
```

### Renommer une colonne

```sql
ALTER TABLE examples
RENAME COLUMN old_column TO new_column;
```

---

## Supprimer

### Supprimer une colonne

```sql
ALTER TABLE examples
DROP COLUMN stock;
```

### Supprimer une table

```sql
DROP TABLE examples;
```

---

# Contraintes rencontrées

## PRIMARY KEY

Identifie de manière unique chaque ligne.

```sql
id SERIAL PRIMARY KEY
```

---

## NOT NULL

Empêche les valeurs NULL.

```sql
firstname VARCHAR(100) NOT NULL
```

---

## UNIQUE

Empêche les doublons.

```sql
email VARCHAR(150) UNIQUE
```

---

## DEFAULT

Définit une valeur par défaut.

```sql
created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
```

---

# Clés étrangères (aperçu)

Permettent de relier des tables.

```sql
teacher_id INT REFERENCES teachers(id)
```

---

# Clé primaire composite (aperçu)

Une clé primaire peut être composée de plusieurs colonnes.

```sql
CREATE TABLE contact_groups (
    contact_id INT REFERENCES contacts(id),
    group_id INT REFERENCES groups(id),
    PRIMARY KEY (contact_id, group_id)
);
```
