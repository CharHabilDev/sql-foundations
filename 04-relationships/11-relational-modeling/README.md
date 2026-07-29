# Chapitre 11 - Modélisation relationnelle

## Objectif

Comprendre comment concevoir une base de données relationnelle en identifiant les différents types de relations entre les tables.

À la fin de ce chapitre, je suis capable de :

- reconnaître les principaux types de relations ;
- choisir la relation adaptée selon le contexte ;
- utiliser des clés étrangères (`FOREIGN KEY`) ;
- garantir l'intégrité référentielle ;
- modéliser une base de données simple.

---

# Notions étudiées

- One-to-One (1:1)
- One-to-Many (1:N)
- Many-to-Many (N:N)
- FOREIGN KEY

---

# Relations étudiées

## One-to-One (1:1)

Une ligne d'une table est associée à une seule ligne d'une autre table.

Exemple :

```text
Person
    │
    │ 1
    │
    │ 1
Passport
```

Projet réalisé :

- `persons`
- `passports`

La relation est assurée grâce à :

- une clé étrangère ;
- une contrainte `UNIQUE` sur `person_id`.

---

## One-to-Many (1:N)

Une ligne peut être associée à plusieurs lignes d'une autre table.

Exemple :

```text
Publisher
      │
      │ 1
      │
      │ N
Books
```

Projet réalisé :

- `publishers`
- `books`

Chaque livre possède un seul éditeur.

Un éditeur peut publier plusieurs livres.

---

## Many-to-Many (N:N)

Deux tables peuvent être liées plusieurs fois entre elles.

Cette relation nécessite une table d'association.

Exemple :

```text
Students
      │
      │
      ▼
Enrollments
      ▲
      │
Courses
```

Projet réalisé :

- `students`
- `courses`
- `enrollments`

La table `enrollments` contient :

- `student_id`
- `course_id`

Une contrainte `UNIQUE(student_id, course_id)` empêche un étudiant de s'inscrire plusieurs fois au même cours.

---

# FOREIGN KEY

Une clé étrangère permet de relier deux tables.

Exemple :

```sql
FOREIGN KEY (publisher_id)
REFERENCES publishers(id)
```

Elle garantit que la valeur référencée existe dans la table parente.

---

# Intégrité référentielle

Les clés étrangères empêchent :

- l'insertion de références inexistantes ;
- la création de relations incohérentes.

Exemple :

```sql
INSERT INTO books (publisher_id)
VALUES (99);
```

PostgreSQL refuse cette insertion si l'éditeur n'existe pas.

---

# Contraintes utilisées

Au cours de ce chapitre, toutes les contraintes ont été nommées afin d'améliorer la lisibilité du schéma.

Préfixes utilisés :

| Préfixe | Signification |
|----------|---------------|
| `pk_` | Primary Key |
| `fk_` | Foreign Key |
| `uq_` | Unique |
| `ck_` | Check |

Cette convention facilite la lecture des messages d'erreur retournés par PostgreSQL.

---

# Organisation

```text
11-relational-modeling/
│
├── README.md
├── exercises.md
├── schema.sql
├── seed.sql
└── tests.sql
```

- **schema.sql** : création des tables et des contraintes.
- **seed.sql** : non utilisé dans ce chapitre.
- **tests.sql** : vérification des contraintes et des relations.

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- identifier une relation One-to-One ;
- identifier une relation One-to-Many ;
- identifier une relation Many-to-Many ;
- créer des clés étrangères ;
- protéger les données grâce à l'intégrité référentielle ;
- utiliser des contraintes nommées (`pk_`, `fk_`, `uq_`, `ck_`) ;
- modéliser un schéma relationnel simple.

---

# Ce qu'on verra ensuite

Le prochain chapitre introduira les **jointures (`JOIN`)**.

Les relations créées dans ce chapitre serviront à relier plusieurs tables dans une même requête afin de récupérer des données complètes.

---

# Résumé

La modélisation relationnelle constitue la base d'une base de données bien conçue.

En choisissant correctement les relations entre les tables et en utilisant les clés étrangères, il est possible de garantir la cohérence des données tout en évitant les duplications.

Ce chapitre prépare directement l'étude des jointures, qui permettront d'exploiter ces relations dans les requêtes SQL.