# Chapitre 9 - Fonctions d'agrégation

## Objectif

Les fonctions d'agrégation permettent de résumer un ensemble de données en une ou plusieurs valeurs.

Contrairement aux requêtes classiques qui retournent plusieurs lignes, elles produisent généralement un résultat unique représentant l'ensemble des enregistrements sélectionnés.

À la fin de ce chapitre, je suis capable de :

- compter des enregistrements ;
- calculer une somme ;
- calculer une moyenne ;
- trouver une valeur minimale ;
- trouver une valeur maximale ;
- construire un tableau de bord statistique simple.

---

# Notions étudiées

- `COUNT()`
- `SUM()`
- `AVG()`
- `MIN()`
- `MAX()`

---

# COUNT()

Compte le nombre d'enregistrements.

```sql
SELECT COUNT(*)
FROM students;
```

Exemple :

```sql
SELECT COUNT(*)
FROM books;
```

---

# SUM()

Calcule la somme d'une colonne numérique.

```sql
SELECT SUM(quantity)
FROM books;
```

Exemple :

```sql
SELECT SUM(grade)
FROM grades;
```

---

# AVG()

Calcule la moyenne d'une colonne numérique.

```sql
SELECT AVG(grade)
FROM grades;
```

Exemple :

```sql
SELECT AVG(quantity)
FROM books;
```

---

# MIN()

Retourne la plus petite valeur.

```sql
SELECT MIN(grade)
FROM grades;
```

Exemple :

```sql
SELECT MIN(borrowed_at)
FROM loans;
```

---

# MAX()

Retourne la plus grande valeur.

```sql
SELECT MAX(grade)
FROM grades;
```

Exemple :

```sql
SELECT MAX(quantity)
FROM books;
```

---

# Combiner plusieurs agrégats

Plusieurs fonctions d'agrégation peuvent être utilisées dans une même requête.

Exemple :

```sql
SELECT
    COUNT(*) AS number_books,
    SUM(quantity) AS total_quantity,
    AVG(quantity) AS average_quantity,
    MIN(quantity) AS lowest_quantity,
    MAX(quantity) AS highest_quantity
FROM books;
```

Cette requête retourne un résumé statistique complet de la table.

---

# Bonnes pratiques

- Utiliser des alias (`AS`) afin de rendre les résultats plus lisibles.
- Employer `COUNT(*)` pour compter le nombre total de lignes.
- Utiliser les fonctions d'agrégation uniquement sur des colonnes numériques ou des dates lorsque cela est pertinent.
- Regrouper plusieurs agrégats dans une seule requête lorsque les statistiques portent sur la même table.

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- compter des lignes avec `COUNT()`;
- calculer une somme avec `SUM()`;
- calculer une moyenne avec `AVG()`;
- rechercher une valeur minimale avec `MIN()`;
- rechercher une valeur maximale avec `MAX()`;
- produire un résumé statistique d'une table.

---

# Mini-projet

Pour mettre en pratique ces notions, j'ai réalisé un petit tableau de bord statistique sur la base **Library Manager**.

Les indicateurs calculés sont notamment :

- nombre de livres ;
- quantité totale de livres ;
- quantité moyenne ;
- quantité minimale ;
- quantité maximale ;
- nombre d'auteurs ;
- nombre d'emprunteurs ;
- nombre d'emprunts ;
- date du premier emprunt ;
- date du dernier emprunt ;
- livre le plus disponible ;
- livre le moins disponible.

---

# Ce qu'on ne verra pas encore

Les fonctions d'agrégation peuvent être encore plus puissantes lorsqu'elles sont combinées avec :

- `GROUP BY`
- `HAVING`

Ces notions seront étudiées dans le chapitre suivant.

---

# Résumé

Les fonctions d'agrégation permettent d'analyser rapidement les données d'une table en produisant des statistiques globales.

Elles sont indispensables pour construire des tableaux de bord, générer des rapports et répondre à des questions telles que :

- Combien d'enregistrements possède une table ?
- Quelle est la moyenne d'une colonne ?
- Quelle est la valeur minimale ou maximale ?
- Quelle est la somme des valeurs d'une colonne ?

Ces fonctions constituent la première étape vers l'analyse de données en SQL. Le chapitre suivant introduira `GROUP BY` et `HAVING`, qui permettront de produire ces mêmes statistiques pour chaque catégorie ou groupe de données.