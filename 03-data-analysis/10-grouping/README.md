# Chapitre 10 - Groupements

## Objectif

Les fonctions d'agrégation permettent de calculer des statistiques sur l'ensemble d'une table.

Avec `GROUP BY`, il devient possible de calculer ces mêmes statistiques pour chaque groupe de données.

Le mot-clé `HAVING` permet ensuite de filtrer les groupes obtenus.

À la fin de ce chapitre, je suis capable de :

- regrouper des lignes selon une ou plusieurs colonnes ;
- calculer des statistiques pour chaque groupe ;
- filtrer les groupes avec `HAVING` ;
- construire un tableau de bord statistique plus détaillé.

---

# Notions étudiées

- `GROUP BY`
- `HAVING`

---

# GROUP BY

`GROUP BY` permet de regrouper les lignes partageant une même valeur.

Exemple :

```sql
SELECT
    is_active,
    COUNT(*)
FROM students
GROUP BY is_active;
```

Résultat :

```text
is_active | count
----------+------
true      | 8
false     | 2
```

Chaque groupe possède alors sa propre statistique.

---

# GROUP BY avec plusieurs fonctions d'agrégation

Il est possible d'utiliser plusieurs fonctions d'agrégation dans une même requête.

```sql
SELECT
    author_id,
    COUNT(*) AS number_books,
    SUM(quantity) AS total_quantity
FROM books
GROUP BY author_id;
```

Cette requête retourne, pour chaque auteur :

- le nombre de livres ;
- le nombre total d'exemplaires.

---

# HAVING

`HAVING` filtre les groupes créés par `GROUP BY`.

Contrairement à `WHERE`, il s'applique **après** le regroupement.

Exemple :

```sql
SELECT
    borrower_id,
    COUNT(*) AS number_loans
FROM loans
GROUP BY borrower_id
HAVING COUNT(*) >= 2;
```

Seuls les emprunteurs ayant réalisé au moins deux emprunts sont affichés.

---

# WHERE ou HAVING ?

Il est important de distinguer les deux.

## WHERE

Filtre les lignes **avant** le regroupement.

```sql
SELECT *
FROM students
WHERE is_active;
```

---

## HAVING

Filtre les groupes **après** le regroupement.

```sql
SELECT
    is_active,
    COUNT(*)
FROM students
GROUP BY is_active
HAVING COUNT(*) >= 2;
```

---

# Combiner plusieurs clauses

Une requête peut utiliser simultanément :

- `WHERE`
- `GROUP BY`
- `HAVING`
- `ORDER BY`

Exemple :

```sql
SELECT
    student_id,
    AVG(grade) AS average_grade
FROM grades
WHERE grade >= 10
GROUP BY student_id
HAVING AVG(grade) >= 15
ORDER BY average_grade DESC;
```

---

# Ordre logique d'une requête

Lorsqu'une requête contient plusieurs clauses, PostgreSQL les traite dans l'ordre suivant :

```text
FROM
↓
WHERE
↓
GROUP BY
↓
HAVING
↓
SELECT
↓
ORDER BY
↓
LIMIT
```

Comprendre cet ordre permet de mieux expliquer le comportement des requêtes.

---

# Bonnes pratiques

- Utiliser des alias (`AS`) pour améliorer la lisibilité.
- Employer `COUNT(*)` pour compter les lignes d'un groupe.
- Utiliser `HAVING` uniquement pour filtrer les résultats d'une agrégation.
- Utiliser `WHERE` pour filtrer les données avant le regroupement.
- Regrouper uniquement sur les colonnes nécessaires.

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- regrouper des données avec `GROUP BY` ;
- calculer des statistiques par groupe ;
- filtrer les groupes avec `HAVING` ;
- combiner `GROUP BY`, `HAVING` et `ORDER BY` ;
- construire un tableau de bord statistique plus détaillé.

---

# Mini-projet

Pour mettre en pratique ces notions, j'ai réalisé un tableau de bord statistique sur la base **Library Manager**.

Les statistiques produites incluent notamment :

- nombre de livres par auteur ;
- quantité totale de livres par auteur ;
- nombre d'emprunts par emprunteur ;
- nombre d'étudiants actifs et inactifs ;
- livre le plus disponible ;
- livre le moins disponible.

Ce mini-projet montre comment `GROUP BY` permet d'obtenir des statistiques détaillées plutôt qu'un simple résumé global.

---

# Ce qu'on ne verra pas encore

Les regroupements seront encore enrichis dans les prochains chapitres grâce à :

- `JOIN`
- sous-requêtes
- CTE (`WITH`)
- fonctions de fenêtre (`OVER`)

Ces notions permettront de produire des analyses beaucoup plus complètes.

---

# Résumé

`GROUP BY` est l'un des outils les plus puissants de SQL.

Il permet de transformer une table en plusieurs groupes afin de calculer des statistiques indépendantes pour chacun d'eux.

Associé aux fonctions d'agrégation (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`) et au mot-clé `HAVING`, il constitue la base de nombreuses analyses de données, tableaux de bord et rapports statistiques utilisés dans les applications professionnelles.