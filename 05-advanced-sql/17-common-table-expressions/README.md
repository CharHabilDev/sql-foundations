# Chapitre 17 - Expressions de table communes (CTE)

## Objectif

Apprendre à utiliser les **Common Table Expressions (CTE)** afin de rendre les requêtes SQL plus lisibles, plus modulaires et plus faciles à maintenir.

À la fin de ce chapitre, je suis capable de :

- créer une CTE avec `WITH` ;
- utiliser plusieurs CTE dans une même requête ;
- remplacer certaines sous-requêtes par des CTE ;
- comprendre le principe des CTE récursifs.

---

# Notions étudiées

- WITH
- Plusieurs CTE
- CTE récursifs (introduction)

---

# Qu'est-ce qu'une CTE ?

Une **Common Table Expression (CTE)** est une table temporaire créée uniquement pendant l'exécution d'une requête.

Elle permet de découper une requête complexe en plusieurs étapes plus simples.

Contrairement à une **VIEW**, une CTE :

- n'est pas enregistrée dans la base de données ;
- n'existe que pendant l'exécution de la requête ;
- disparaît automatiquement une fois la requête terminée.

---

# WITH

Une CTE est créée avec le mot-clé `WITH`.

Exemple :

```sql
WITH expensive_medicines AS
(
    SELECT
        name,
        price
    FROM medicines
    WHERE price > 15
)

SELECT *
FROM expensive_medicines;
```

La CTE est immédiatement utilisée dans la requête qui suit.

---

# Plusieurs CTE

Une requête peut contenir plusieurs CTE séparées par des virgules.

Exemple :

```sql
WITH stock_summary AS
(
    ...
),

price_summary AS
(
    ...
)

SELECT ...
```

Cette approche permet de séparer les différentes étapes d'un calcul.

---

# Remplacer une sous-requête

Certaines sous-requêtes peuvent être remplacées par une CTE afin d'améliorer la lisibilité.

Sous-requête :

```sql
SELECT ...
FROM ...
WHERE ...
(
    SELECT ...
)
```

CTE :

```sql
WITH result AS
(
    SELECT ...
)

SELECT ...
FROM result;
```

Les deux solutions produisent souvent le même résultat, mais la CTE est généralement plus claire lorsque la logique devient complexe.

---

# CTE récursifs

Une CTE récursive se construit avec `WITH RECURSIVE`.

Elle permet de parcourir des structures hiérarchiques ou de générer des suites de valeurs.

Exemple :

```sql
WITH RECURSIVE numbers AS
(
    SELECT 1 AS n

    UNION ALL

    SELECT n + 1
    FROM numbers
    WHERE n < 10
)

SELECT *
FROM numbers;
```

Dans ce chapitre, l'objectif est uniquement de comprendre le principe.

---

# Organisation

```text
17-common-table-expressions/
│
├── README.md
├── exercises.md
└── queries.sql
```

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- créer une CTE avec `WITH` ;
- utiliser plusieurs CTE dans une même requête ;
- organiser une requête complexe en plusieurs étapes ;
- remplacer certaines sous-requêtes par des CTE ;
- comprendre le fonctionnement d'une CTE récursive simple.

---

# Bonnes pratiques

- Donner un nom explicite à chaque CTE.
- Utiliser une CTE lorsqu'une étape intermédiaire améliore la lisibilité.
- Éviter de créer des CTE inutiles pour des requêtes très simples.
- Utiliser plusieurs CTE lorsque chaque étape représente un calcul distinct.
- Préférer une CTE à une succession de sous-requêtes imbriquées lorsque la requête devient difficile à lire.

---

# Ce qu'on verra ensuite

Le prochain chapitre abordera les **fonctions conditionnelles avancées**, permettant de gérer plus finement les valeurs `NULL`, les comparaisons et les traitements conditionnels dans les requêtes SQL.

---

# Résumé

Les CTE permettent de construire des requêtes SQL plus lisibles en découpant un problème complexe en plusieurs étapes temporaires.

Elles constituent une excellente alternative aux sous-requêtes imbriquées et sont largement utilisées dans les applications professionnelles et les analyses de données.