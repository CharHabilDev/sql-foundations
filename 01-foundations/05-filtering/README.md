# Chapitre 5 - Filtrage et lecture des données

## Objectif

Ce chapitre est consacré à la lecture et au filtrage des données à l'aide des requêtes SQL.

Après avoir appris à créer des bases de données, manipuler les données (CRUD) et garantir leur intégrité avec les contraintes, nous apprenons maintenant à récupérer uniquement les informations dont nous avons besoin.

---

# Notions étudiées

- `SELECT`
- `WHERE`
- `AND`
- `OR`
- `NOT`
- `DISTINCT`
- `ORDER BY`
- `LIMIT`
- `OFFSET`

---

# SELECT

Permet de lire les données d'une ou plusieurs colonnes.

### Toutes les colonnes

```sql
SELECT *
FROM students;
```

### Colonnes spécifiques

```sql
SELECT firstname, lastname
FROM students;
```

---

# WHERE

Permet de filtrer les lignes selon une condition.

```sql
SELECT *
FROM students
WHERE average_grade > 15;
```

---

# AND

Combine plusieurs conditions qui doivent toutes être vraies.

```sql
SELECT *
FROM students
WHERE is_active
AND average_grade >= 15;
```

---

# OR

Retourne les lignes lorsqu'au moins une condition est vraie.

```sql
SELECT *
FROM teachers
WHERE subject = 'Mathematics'
OR subject = 'Physics';
```

---

# NOT

Inverse une condition.

```sql
SELECT *
FROM students
WHERE NOT is_active;
```

---

# DISTINCT

Supprime les doublons du résultat.

```sql
SELECT DISTINCT subject
FROM teachers;
```

---

# ORDER BY

Trie les résultats.

Ordre croissant :

```sql
SELECT *
FROM students
ORDER BY lastname ASC;
```

Ordre décroissant :

```sql
SELECT *
FROM students
ORDER BY average_grade DESC;
```

---

# LIMIT

Limite le nombre de lignes retournées.

```sql
SELECT *
FROM students
LIMIT 5;
```

---

# OFFSET

Ignore un certain nombre de lignes avant de retourner le résultat.

```sql
SELECT *
FROM students
LIMIT 5 OFFSET 5;
```

Cette requête affiche les étudiants de la 6ᵉ à la 10ᵉ ligne.

---

# Combiner plusieurs clauses

Les différentes clauses peuvent être combinées pour obtenir des résultats plus précis.

Exemple :

```sql
SELECT *
FROM students
WHERE is_active
AND average_grade > 12
ORDER BY average_grade DESC
LIMIT 5;
```

Cette requête :

- sélectionne les étudiants actifs ;
- conserve uniquement ceux ayant une moyenne supérieure à 12 ;
- trie les résultats par moyenne décroissante ;
- affiche les cinq premiers.

---

# Ordre logique d'une requête SQL

Les clauses SQL sont généralement écrites dans l'ordre suivant :

```sql
SELECT
FROM
WHERE
ORDER BY
LIMIT
OFFSET
```

Exemple :

```sql
SELECT firstname, lastname
FROM students
WHERE is_active
ORDER BY lastname
LIMIT 10
OFFSET 10;
```

---

# Bonnes pratiques

- Sélectionner uniquement les colonnes nécessaires plutôt que d'utiliser systématiquement `SELECT *`.
- Utiliser `WHERE` pour réduire le nombre de lignes retournées.
- Trier les résultats avec `ORDER BY` lorsque l'ordre est important.
- Limiter les résultats avec `LIMIT` pour éviter d'afficher des milliers de lignes inutilement.
- Utiliser `DISTINCT` uniquement lorsque des doublons peuvent apparaître.
- Écrire les mots-clés SQL en majuscules pour améliorer la lisibilité.

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- lire les données d'une table ;
- sélectionner uniquement certaines colonnes ;
- filtrer les données avec `WHERE` ;
- combiner plusieurs conditions avec `AND`, `OR` et `NOT` ;
- supprimer les doublons avec `DISTINCT` ;
- trier les résultats avec `ORDER BY` ;
- limiter le nombre de lignes avec `LIMIT` ;
- parcourir les résultats avec `OFFSET` ;
- construire des requêtes combinant plusieurs clauses.

---

# Résumé

Le filtrage des données est l'une des compétences fondamentales en SQL.

Grâce aux différentes clauses étudiées, il est possible de rechercher rapidement des informations précises dans une base de données, de trier les résultats et de limiter les données affichées.

Ces notions serviront de base aux chapitres suivants consacrés aux fonctions d'agrégation (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`), au regroupement des données (`GROUP BY`) et aux jointures (`JOIN`).