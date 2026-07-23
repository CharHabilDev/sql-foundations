# Chapitre 3 – Manipulation des données (CRUD)

## Objectifs

À la fin de ce chapitre, je suis capable de :

- Insérer des données avec `INSERT`.
- Lire des données avec `SELECT`.
- Modifier des données avec `UPDATE`.
- Supprimer des données avec `DELETE`.
- Comprendre le rôle de `WHERE`.
- Utiliser les valeurs booléennes (`TRUE` / `FALSE`).

---

# CRUD

CRUD est l'acronyme de :

| Lettre | Signification | SQL |
|---------|---------------|-----|
| C | Create | INSERT |
| R | Read | SELECT |
| U | Update | UPDATE |
| D | Delete | DELETE |

Ce sont les quatre opérations fondamentales réalisées sur une base de données.

---

# INSERT

Permet d'ajouter une ou plusieurs lignes dans une table.

Exemple :

```sql
INSERT INTO students (firstname, lastname)
VALUES ('Lucas', 'Bernard');
```

Insertion multiple :

```sql
INSERT INTO students (...)
VALUES
    (...),
    (...),
    (...);
```

Pourquoi utiliser une insertion multiple ?

- plus lisible ;
- plus rapide ;
- moins de requêtes envoyées au serveur.

---

# SELECT

Permet de consulter les données.

Toutes les colonnes :

```sql
SELECT * FROM students;
```

Certaines colonnes :

```sql
SELECT firstname, lastname
FROM students;
```

---

# WHERE

Permet de filtrer les résultats.

Exemples :

```sql
SELECT *
FROM students
WHERE id = 5;
```

```sql
SELECT *
FROM students
WHERE is_active = TRUE;
```

Sans `WHERE`, la requête concerne toutes les lignes de la table.

---

# UPDATE

Permet de modifier des données.

Exemple :

```sql
UPDATE students
SET email = 'nouveau@email.com'
WHERE id = 7;
```

Toujours vérifier la présence d'un `WHERE`.

Sans `WHERE`, toutes les lignes seront modifiées.

---

# DELETE

Permet de supprimer des données.

Exemple :

```sql
DELETE FROM students
WHERE id = 3;
```

Sans `WHERE`, toutes les lignes de la table seront supprimées.

---

# TRUE et FALSE

Les colonnes de type `BOOLEAN` utilisent généralement :

```sql
TRUE
FALSE
```

Même si PostgreSQL accepte aussi :

```sql
1
0
```

L'utilisation de `TRUE` et `FALSE` est plus lisible et constitue la convention recommandée.

---

# Organisation du projet

```
03-crud/
├── schema.sql
├── seed.sql
├── exercises.sql
├── exercices.md
└── README.md
```

## schema.sql

Contient uniquement la structure de la base de données.

## seed.sql

Contient les données de départ.

## exercises.sql

Contient les exercices et les requêtes réalisées pendant le chapitre.

## exercises.md

Contient l'énoncé des exercices.

## README.md

Résumé des notions apprises.

---

# Jeu de données

Création d'un jeu de données composé de :

- 10 étudiants
- 5 enseignants
- 5 salles de classe

Ce jeu de données sera réutilisé dans les chapitres suivants.

---

# Bonnes pratiques

- Utiliser des noms de colonnes explicites.
- Toujours écrire un `WHERE` pour les `UPDATE` et `DELETE`.
- Préférer `TRUE` et `FALSE` à `1` et `0`.
- Utiliser un jeu de données réaliste pour les exercices.
- Vérifier les résultats avec un `SELECT` avant et après une modification importante.

---

# À retenir

Les opérations CRUD sont le cœur du SQL.

La majorité des applications effectuent continuellement ces quatre opérations :

- créer des données ;
- lire des données ;
- modifier des données ;
- supprimer des données.

Maîtriser ces commandes est indispensable avant d'aborder les requêtes plus avancées.