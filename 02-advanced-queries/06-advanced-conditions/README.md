# Chapitre 6 - Conditions avancées

## Objectif

Ce chapitre approfondit les possibilités offertes par la clause `WHERE` en introduisant de nouveaux opérateurs permettant d'effectuer des recherches plus précises.

À la fin de ce chapitre, je suis capable de :

- rechercher du texte ;
- rechercher plusieurs valeurs ;
- rechercher dans un intervalle ;
- rechercher des valeurs `NULL` ;
- combiner plusieurs conditions dans une même requête.

---

# Notions étudiées

- `LIKE`
- `ILIKE`
- `IN`
- `BETWEEN`
- `IS NULL`

---

# LIKE

Permet de rechercher un texte à l'aide de caractères génériques (wildcards).

## Caractères spéciaux

| Caractère | Signification |
|-----------|---------------|
| `%` | Zéro, un ou plusieurs caractères |
| `_` | Exactement un caractère |

### Commence par

```sql
SELECT *
FROM students
WHERE firstname LIKE 'A%';
```

Tous les étudiants dont le prénom commence par **A**.

---

### Se termine par

```sql
SELECT *
FROM students
WHERE lastname LIKE '%son';
```

Tous les étudiants dont le nom se termine par **son**.

---

### Contient

```sql
SELECT *
FROM teachers
WHERE firstname LIKE '%ar%';
```

Tous les prénoms contenant **ar**.

---

# ILIKE

Fonctionne comme `LIKE`, mais sans tenir compte des majuscules et des minuscules.

```sql
SELECT *
FROM courses
WHERE title ILIKE '%math%';
```

Cette requête trouve par exemple :

- Mathematics
- mathematics
- MATHEMATICS

---

# IN

Permet de tester plusieurs valeurs sans multiplier les `OR`.

Au lieu de :

```sql
WHERE title = 'Mathematics'
OR title = 'Physics'
OR title = 'English';
```

on écrit :

```sql
WHERE title IN (
    'Mathematics',
    'Physics',
    'English'
);
```

---

# BETWEEN

Permet de rechercher une valeur comprise dans un intervalle.

## Valeurs numériques

```sql
SELECT *
FROM grades
WHERE grade BETWEEN 10 AND 15;
```

Équivalent à :

```sql
WHERE grade >= 10
AND grade <= 15;
```

---

## Dates

```sql
SELECT *
FROM students
WHERE birthdate
BETWEEN '2004-01-01'
AND '2004-12-31';
```

---

# IS NULL

Permet de rechercher les colonnes dont la valeur est `NULL`.

```sql
SELECT *
FROM students
WHERE phone_number IS NULL;
```

Pour rechercher les valeurs non nulles :

```sql
SELECT *
FROM students
WHERE phone_number IS NOT NULL;
```

⚠️ Une valeur `NULL` ne se compare jamais avec `=` ou `!=`.

Incorrect :

```sql
WHERE phone_number = NULL;
```

Correct :

```sql
WHERE phone_number IS NULL;
```

---

# Combiner plusieurs conditions

Les nouveaux opérateurs peuvent être utilisés avec les notions étudiées précédemment.

Exemple :

```sql
SELECT firstname, lastname
FROM students
WHERE is_active
AND firstname LIKE 'A%'
ORDER BY lastname;
```

---

# Bonnes pratiques

- Utiliser `ILIKE` lorsqu'on ne souhaite pas tenir compte de la casse.
- Préférer `IN` à plusieurs `OR`.
- Utiliser `BETWEEN` pour les intervalles de nombres ou de dates.
- Toujours utiliser `IS NULL` et `IS NOT NULL` avec les valeurs nulles.
- Vérifier le type des colonnes avant d'utiliser un opérateur (par exemple, `LIKE` s'applique aux chaînes de caractères, pas aux dates).

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- rechercher un texte avec `LIKE` ;
- effectuer une recherche insensible à la casse avec `ILIKE` ;
- rechercher plusieurs valeurs avec `IN` ;
- rechercher dans un intervalle avec `BETWEEN` ;
- rechercher les valeurs nulles avec `IS NULL` ;
- combiner ces opérateurs avec `WHERE`, `AND`, `OR`, `NOT`, `ORDER BY` et `LIMIT`.

---

# Résumé

Les conditions avancées rendent les requêtes SQL plus expressives et plus lisibles.

Elles permettent notamment de :

- rechercher un texte partiellement ;
- ignorer la casse lors d'une recherche ;
- éviter les longues séries de `OR` ;
- rechercher des plages de valeurs ou de dates ;
- gérer correctement les valeurs `NULL`.

Ces notions seront réutilisées dans les chapitres suivants, notamment avec les fonctions de dates, les fonctions de chaînes, les agrégations et les jointures.