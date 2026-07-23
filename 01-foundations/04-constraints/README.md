# Chapitre 4 - Constraints

## Objectif

Les contraintes permettent de garantir l'intégrité des données en empêchant l'insertion de valeurs incohérentes dans une base de données.

Dans ce chapitre, nous avons appris à créer des contraintes lors de la création d'une table et à les ajouter ultérieurement avec `ALTER TABLE`.

---

# Contraintes étudiées

## PRIMARY KEY

Identifie de manière unique chaque ligne d'une table.

Caractéristiques :

- Valeur unique
- Ne peut pas être NULL
- Une seule clé primaire par table

Exemple :

```sql
id SERIAL PRIMARY KEY
```

---

## NOT NULL

Empêche une colonne de contenir une valeur `NULL`.

Exemple :

```sql
firstname VARCHAR(100) NOT NULL
```

Après création :

```sql
ALTER TABLE students
ALTER COLUMN firstname
SET NOT NULL;
```

---

## UNIQUE

Empêche les doublons.

Exemple :

```sql
email VARCHAR(150) UNIQUE
```

Ou avec un nom explicite :

```sql
email VARCHAR(150)
    CONSTRAINT uq_students_email UNIQUE
```

Après création :

```sql
ALTER TABLE students
ADD CONSTRAINT uq_students_email
UNIQUE(email);
```

---

## DEFAULT

Attribue automatiquement une valeur lorsqu'aucune n'est fournie.

Exemple :

```sql
is_active BOOLEAN DEFAULT TRUE
```

Après création :

```sql
ALTER TABLE students
ALTER COLUMN is_active
SET DEFAULT TRUE;
```

---

## CHECK

Vérifie qu'une condition est respectée.

Exemple :

```sql
average_grade NUMERIC(4,2)
CONSTRAINT ck_students_average_grade
CHECK (average_grade BETWEEN 0 AND 20)
```

Après création :

```sql
ALTER TABLE students
ADD CONSTRAINT ck_students_average_grade
CHECK (average_grade BETWEEN 0 AND 20);
```

---

## FOREIGN KEY

Relie une table à une autre afin de garantir la cohérence des relations.

Exemple :

```sql
department_id INT
CONSTRAINT fk_employees_department
REFERENCES departments(id)
```

Après création :

```sql
ALTER TABLE employees
ADD CONSTRAINT fk_employees_department
FOREIGN KEY (department_id)
REFERENCES departments(id);
```

---

# ALTER TABLE

La commande `ALTER TABLE` permet de modifier une table existante.

Les opérations étudiées :

Ajouter une colonne :

```sql
ALTER TABLE students
ADD COLUMN phone_number VARCHAR(20);
```

Modifier une colonne :

```sql
ALTER TABLE students
ALTER COLUMN average_grade
SET DEFAULT 0;
```

Ajouter une contrainte :

```sql
ALTER TABLE students
ADD CONSTRAINT ck_students_average_grade
CHECK (average_grade BETWEEN 0 AND 20);
```

---

# Convention de nommage

Les contraintes peuvent être nommées afin de faciliter leur identification.

Conventions courantes :

| Préfixe | Signification | Exemple |
|---------|---------------|----------|
| pk | Primary Key | `pk_students` |
| fk | Foreign Key | `fk_employees_department` |
| uq | Unique | `uq_students_email` |
| ck | Check | `ck_students_average_grade` |

---

# Organisation du chapitre

```text
04-constraints/
│
├── README.md
├── notes.md (optionnel)
│
├── constraints_db/
│   ├── schema.sql
│   ├── seed.sql
│   ├── tests.sql
│   └── exercices.md
│
└── school_db/
    ├── schema.sql
    ├── exercises.sql
    ├── tests.sql
    └── README.md
```

---

# Ce que j'ai appris

- Créer des contraintes lors d'un `CREATE TABLE`.
- Ajouter des contraintes avec `ALTER TABLE`.
- Modifier une colonne avec `ALTER COLUMN`.
- Ajouter une nouvelle colonne avec `ADD COLUMN`.
- Garantir l'intégrité des données grâce aux contraintes.
- Comprendre la différence entre une propriété de colonne (`NOT NULL`, `DEFAULT`) et une contrainte (`PRIMARY KEY`, `UNIQUE`, `CHECK`, `FOREIGN KEY`).
- Nommer les contraintes pour améliorer la lisibilité et la maintenance.

---

# Bonnes pratiques

- Définir les contraintes dès la création de la table lorsque c'est possible.
- Nommer explicitement les contraintes importantes (`CHECK`, `UNIQUE`, `FOREIGN KEY`).
- Utiliser `CHECK` pour valider les règles métier.
- Utiliser `DEFAULT` pour éviter des valeurs manquantes.
- Utiliser les clés étrangères pour assurer la cohérence entre les tables.
- Éviter de modifier le modèle de données sans nécessité ; privilégier l'ajout de contraintes lorsque l'objectif est d'améliorer l'intégrité.

---

# Résumé

À la fin de ce chapitre, la base de données est capable de protéger automatiquement les données contre de nombreuses erreurs :

- doublons (`UNIQUE`) ;
- valeurs manquantes (`NOT NULL`) ;
- valeurs invalides (`CHECK`) ;
- valeurs par défaut (`DEFAULT`) ;
- relations incohérentes entre les tables (`FOREIGN KEY`).

Les contraintes constituent une première ligne de défense contre les erreurs de saisie et garantissent une meilleure qualité des données.