# School Database - Constraints

## Objectif

Ce mini-projet consiste à améliorer la base de données `school_db` créée dans les chapitres précédents en ajoutant différentes contraintes afin de garantir l'intégrité des données.

## Contraintes ajoutées

### average_grade

- Valeur par défaut : `0.00`
- Valeurs autorisées : entre `0` et `20`

```sql
CHECK (average_grade BETWEEN 0 AND 20)
DEFAULT 0.00
```

### phone_number

Ajout d'une nouvelle colonne permettant de stocker le numéro de téléphone d'un étudiant.

```sql
phone_number VARCHAR(20)
```

## Commandes utilisées

### Ajouter une contrainte CHECK

```sql
ALTER TABLE students
ADD CONSTRAINT ck_average_grade
CHECK (average_grade BETWEEN 0 AND 20);
```

### Ajouter une valeur par défaut

```sql
ALTER TABLE students
ALTER COLUMN average_grade
SET DEFAULT 0.00;
```

### Ajouter une colonne

```sql
ALTER TABLE students
ADD COLUMN phone_number VARCHAR(20);
```

## Structure finale de la table

La table `students` contient désormais :

- id
- firstname
- lastname
- email
- birth_date
- enrolled_at
- average_grade
- is_active
- phone_number

## Concepts appris

- ALTER TABLE
- ADD COLUMN
- ALTER COLUMN
- SET DEFAULT
- ADD CONSTRAINT
- CHECK
- Modification d'une table existante

## Bonnes pratiques

- Utiliser `ALTER TABLE` pour faire évoluer une base existante.
- Nommer les contraintes importantes (`CHECK`, `UNIQUE`, `FOREIGN KEY`) facilite la maintenance.
- Conserver `schema.sql` comme représentation de l'état final de la base.
- Utiliser `exercises.sql` pour conserver les étapes de modification réalisées pendant l'apprentissage.