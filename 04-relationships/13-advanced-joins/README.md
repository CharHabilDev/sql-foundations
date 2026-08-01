# Chapitre 13 - Jointures avancées

## Objectif

Approfondir l'utilisation des jointures en SQL en apprenant à :

- joindre une table avec elle-même (`SELF JOIN`) ;
- combiner plusieurs jointures dans une même requête ;
- exploiter les relations entre plusieurs tables ;
- produire des analyses plus complètes grâce aux jointures.

À la fin de ce chapitre, je suis capable de :

- utiliser un `SELF JOIN` ;
- écrire des requêtes comportant plusieurs `JOIN` ;
- combiner les jointures avec `GROUP BY`, `HAVING` et les fonctions d'agrégation.

---

# Notions étudiées

- Self Join
- Jointures multiples

---

# SELF JOIN

Un `SELF JOIN` consiste à joindre une table avec elle-même.

Cette technique est utilisée lorsqu'une table contient une clé étrangère pointant vers sa propre clé primaire.

Exemple :

```text
Employees
---------
id
firstname
lastname
position
manager_id
```

Chaque employé peut avoir un responsable qui est lui-même un employé.

Exemple :

```sql
SELECT
    e.firstname,
    m.firstname
FROM employees AS e
LEFT JOIN employees AS m
    ON e.manager_id = m.id;
```

Applications courantes :

- employés et responsables ;
- catégories et sous-catégories ;
- commentaires et réponses ;
- dossiers parents/enfants.

---

# Jointures multiples

Une requête peut relier plusieurs tables successivement.

Exemple :

```text
Students
     │
Enrollments
     │
Courses
```

```sql
SELECT
    s.firstname,
    c.title,
    e.grade
FROM enrollments AS e
INNER JOIN students AS s
    ON e.student_id = s.id
INNER JOIN courses AS c
    ON e.course_id = c.id;
```

Les jointures multiples permettent de construire des requêtes riches en exploitant tout le modèle relationnel.

---

# Combiner avec GROUP BY

Les jointures peuvent être utilisées avec les fonctions d'agrégation.

Exemple :

```sql
SELECT
    c.title,
    COUNT(*) AS number_students
FROM grades AS g
INNER JOIN courses AS c
    ON g.course_id = c.id
GROUP BY
    c.id,
    c.title;
```

---

# Organisation

```text
13-advanced-joins/
│
├── README.md
├── exercises.md
├── schema.sql
├── seed.sql
└── queries.sql
```

- **schema.sql** : structure de la base `company_db` utilisée pour le Self Join.
- **seed.sql** : données d'exemple.
- **queries.sql** : toutes les requêtes réalisées au cours du chapitre.

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- réaliser un `SELF JOIN` ;
- relier plusieurs tables dans une même requête ;
- utiliser plusieurs `INNER JOIN` successifs ;
- combiner les jointures avec `GROUP BY` ;
- utiliser `HAVING` après une jointure ;
- produire des rapports plus complets à partir de plusieurs tables.

---

# Bonnes pratiques

- Utiliser des alias (`AS`) pour toutes les tables.
- Écrire une jointure par ligne.
- Donner des alias explicites aux colonnes calculées.
- Grouper de préférence sur la clé primaire (`id`) plutôt que sur un nom ou un prénom.
- Sélectionner uniquement les colonnes nécessaires.

---

# Ce qu'on verra ensuite

Les prochains chapitres introduiront des fonctionnalités SQL encore plus avancées, notamment :

- fonctions conditionnelles (`CASE`, `COALESCE`, `NULLIF`) ;
- sous-requêtes ;
- CTE (`WITH`) ;
- vues (`VIEW`).

Ces outils permettront de construire des requêtes plus puissantes et plus lisibles.

---

# Résumé

Les jointures avancées permettent d'exploiter pleinement un modèle relationnel.

Le `SELF JOIN` relie une table à elle-même afin de représenter des relations hiérarchiques, tandis que les jointures multiples permettent de parcourir plusieurs tables dans une seule requête.

Combinées aux fonctions d'agrégation et aux regroupements, elles constituent la base de nombreuses analyses réalisées sur des bases de données relationnelles.