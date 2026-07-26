# Chapitre 8 - Fonctions de chaînes

## Objectif

Les fonctions de chaînes permettent de manipuler les données textuelles directement dans les requêtes SQL.

Elles sont utilisées pour modifier la casse d'un texte, calculer sa longueur, extraire une partie d'une chaîne ou encore concaténer plusieurs valeurs.

À la fin de ce chapitre, je suis capable de :

- convertir un texte en majuscules ou en minuscules ;
- connaître la longueur d'une chaîne de caractères ;
- extraire une partie d'un texte ;
- assembler plusieurs chaînes ;
- combiner plusieurs fonctions dans une même requête.

---

# Notions étudiées

- `LOWER()`
- `UPPER()`
- `LENGTH()`
- `SUBSTRING()`
- `CONCAT()`

---

# LOWER()

Convertit une chaîne de caractères en minuscules.

```sql
SELECT LOWER('PostgreSQL');
```

Résultat :

```text
postgresql
```

Exemple avec une colonne :

```sql
SELECT LOWER(firstname)
FROM students;
```

---

# UPPER()

Convertit une chaîne de caractères en majuscules.

```sql
SELECT UPPER('PostgreSQL');
```

Résultat :

```text
POSTGRESQL
```

Exemple :

```sql
SELECT UPPER(lastname)
FROM teachers;
```

---

# LENGTH()

Retourne le nombre de caractères d'une chaîne.

```sql
SELECT LENGTH('PostgreSQL');
```

Résultat :

```text
10
```

Exemple :

```sql
SELECT firstname,
       LENGTH(firstname) AS firstname_length
FROM students;
```

---

# SUBSTRING()

Permet d'extraire une partie d'une chaîne.

Syntaxe :

```sql
SUBSTRING(expression FROM position FOR longueur)
```

Exemple :

```sql
SELECT SUBSTRING('PostgreSQL' FROM 1 FOR 6);
```

Résultat :

```text
Postgr
```

Exemple avec une colonne :

```sql
SELECT SUBSTRING(firstname FROM 1 FOR 3)
FROM students;
```

---

# CONCAT()

Assemble plusieurs chaînes de caractères.

```sql
SELECT CONCAT('Jean', ' ', 'Dupont');
```

Résultat :

```text
Jean Dupont
```

Exemple avec plusieurs colonnes :

```sql
SELECT CONCAT(firstname, ' ', lastname)
FROM students;
```

---

# Combiner plusieurs fonctions

Les fonctions peuvent être imbriquées afin d'obtenir des résultats plus élaborés.

Exemple :

```sql
SELECT UPPER(CONCAT(firstname, ' ', lastname))
FROM students;
```

Autre exemple :

```sql
SELECT SUBSTRING(LOWER(lastname) FROM 1 FOR 3)
FROM teachers;
```

---

# Trier à l'aide d'une fonction

Une fonction peut être utilisée dans `ORDER BY`.

Exemple :

```sql
SELECT title
FROM courses
ORDER BY LENGTH(title) DESC;
```

Les cours sont alors triés du titre le plus long au plus court.

---

# Bonnes pratiques

- Utiliser des alias (`AS`) pour rendre les résultats plus lisibles.
- Utiliser `CONCAT()` plutôt que de construire manuellement une chaîne complexe.
- Combiner les fonctions lorsque cela simplifie la requête.
- Éviter les transformations inutiles sur de très grands volumes de données afin de préserver les performances.

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- convertir une chaîne en majuscules ou en minuscules ;
- calculer la longueur d'un texte ;
- extraire une partie d'une chaîne ;
- concaténer plusieurs colonnes ;
- combiner plusieurs fonctions dans une même requête ;
- trier des résultats à partir d'une fonction.

---

# Résumé

Les fonctions de chaînes permettent de transformer et de présenter les données textuelles directement dans PostgreSQL.

Elles sont particulièrement utiles pour :

- uniformiser les textes ;
- construire des noms complets ;
- générer des libellés lisibles ;
- extraire une partie d'une valeur ;
- trier ou filtrer des données en fonction de leur contenu.

Ces fonctions sont très courantes dans les applications web et seront régulièrement combinées avec les fonctions de dates, les agrégations et les jointures dans les chapitres suivants.