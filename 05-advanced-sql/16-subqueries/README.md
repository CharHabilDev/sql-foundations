# Chapitre 16 - Sous-requêtes

## Objectif

Apprendre à utiliser les sous-requêtes afin de réaliser des analyses plus avancées et de construire des requêtes SQL plus puissantes.

À la fin de ce chapitre, je suis capable de :

- écrire des sous-requêtes simples ;
- utiliser une sous-requête dans `WHERE`, `SELECT` et `FROM` ;
- écrire des sous-requêtes corrélées ;
- comparer une solution utilisant un `JOIN` avec une solution utilisant une sous-requête.

---

# Notions étudiées

- Sous-requêtes simples
- Sous-requêtes corrélées

---

# Qu'est-ce qu'une sous-requête ?

Une sous-requête est une requête SQL imbriquée à l'intérieur d'une autre requête.

Elle est exécutée afin de fournir une valeur, un ensemble de valeurs ou un résultat utilisé par la requête principale.

Exemple :

```sql
SELECT
    name,
    price
FROM medicines
WHERE price >
(
    SELECT AVG(price)
    FROM medicines
);
```

---

# Sous-requêtes dans WHERE

Une sous-requête peut être utilisée pour filtrer les résultats.

Applications :

- prix supérieur à la moyenne ;
- stock supérieur à la moyenne ;
- catégories contenant certains médicaments ;
- fournisseurs répondant à une condition particulière.

---

# Sous-requêtes dans SELECT

Une sous-requête peut retourner une valeur calculée affichée avec chaque ligne.

Exemple :

```sql
SELECT
    name,
    (
        SELECT AVG(price)
        FROM medicines
    ) AS average_price
FROM medicines;
```

---

# Sous-requêtes dans FROM

Une sous-requête peut être utilisée comme une table temporaire.

Exemple :

```sql
SELECT *
FROM
(
    SELECT
        category_id,
        SUM(stock) AS total_stock
    FROM medicines
    GROUP BY category_id
) AS stock_summary;
```

Cette technique est utile pour réutiliser un résultat intermédiaire.

---

# Sous-requêtes corrélées

Une sous-requête corrélée dépend de la ligne actuellement traitée par la requête principale.

Exemple :

```sql
SELECT
    m.name,
    m.price
FROM medicines AS m
WHERE m.price >
(
    SELECT AVG(price)
    FROM medicines
    WHERE category_id = m.category_id
);
```

La sous-requête est exécutée pour chaque médicament.

---

# Comparaison : JOIN vs Sous-requête

Les deux approches permettent parfois d'obtenir le même résultat.

### JOIN

```sql
SELECT
    m.name,
    c.name
FROM medicines AS m
INNER JOIN categories AS c
    ON m.category_id = c.id;
```

### Sous-requête

```sql
SELECT
    m.name,
    (
        SELECT c.name
        FROM categories AS c
        WHERE c.id = m.category_id
    ) AS category
FROM medicines AS m;
```

Dans ce cas, le `JOIN` est généralement plus lisible et plus adapté.

---

# Organisation

```text
16-subqueries/
│
├── README.md
├── exercises.md
└── queries.sql
```

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- utiliser une sous-requête dans différentes parties d'une requête SQL ;
- écrire des sous-requêtes corrélées ;
- utiliser `IN` et `EXISTS` avec des sous-requêtes ;
- construire des requêtes plus complexes sans créer de vues ;
- choisir entre une sous-requête et une jointure selon le problème à résoudre.

---

# Bonnes pratiques

- Préférer un `JOIN` lorsqu'il permet d'obtenir le même résultat de manière plus lisible.
- Utiliser une sous-requête lorsqu'une valeur calculée est nécessaire.
- Donner un alias explicite aux sous-requêtes utilisées dans `FROM`.
- Éviter les sous-requêtes inutilement imbriquées.
- Vérifier si une sous-requête corrélée est réellement nécessaire.

---

# Ce qu'on verra ensuite

Le prochain chapitre présentera les **CTE (Common Table Expressions)** avec `WITH`.

Les CTE permettent de découper une requête complexe en plusieurs étapes plus lisibles et remplacent avantageusement certaines sous-requêtes.

---

# Résumé

Les sous-requêtes permettent d'utiliser le résultat d'une requête à l'intérieur d'une autre.

Elles sont particulièrement utiles pour effectuer des comparaisons avec des valeurs calculées, construire des analyses avancées et résoudre certains problèmes de manière plus naturelle qu'avec des jointures seules.