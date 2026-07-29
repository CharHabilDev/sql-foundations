# Chapitre 12 - Jointures

## Objectif

Apprendre à combiner les données de plusieurs tables grâce aux relations définies par les clés étrangères.

À la fin de ce chapitre, je suis capable de :

- relier plusieurs tables avec des jointures ;
- comprendre les différences entre les principaux types de `JOIN` ;
- choisir la jointure adaptée selon le résultat attendu ;
- utiliser des alias pour écrire des requêtes plus lisibles.

---

# Notions étudiées

- `INNER JOIN`
- `LEFT JOIN`
- `RIGHT JOIN`
- `FULL OUTER JOIN`
- Alias (`AS`)

---

# INNER JOIN

`INNER JOIN` retourne uniquement les lignes possédant une correspondance dans les deux tables.

Exemple :

```sql
SELECT
    b.title,
    a.firstname,
    a.lastname
FROM books AS b
INNER JOIN authors AS a
    ON b.author_id = a.id;
```

Utilisation :

- récupérer le titre d'un livre et son auteur ;
- afficher une note avec le nom de l'étudiant ;
- afficher un emprunt avec le nom de l'emprunteur.

---

# LEFT JOIN

`LEFT JOIN` retourne toutes les lignes de la table située à gauche.

Lorsque la table de droite ne possède aucune correspondance, les colonnes retournent `NULL`.

Exemple :

```sql
SELECT
    a.firstname,
    a.lastname,
    b.title
FROM authors AS a
LEFT JOIN books AS b
    ON a.id = b.author_id;
```

Utilisation :

- afficher les auteurs n'ayant publié aucun livre ;
- afficher les étudiants non inscrits à un cours ;
- afficher les emprunteurs n'ayant effectué aucun emprunt.

---

# RIGHT JOIN

`RIGHT JOIN` fonctionne comme `LEFT JOIN`, mais conserve toutes les lignes de la table située à droite.

Exemple :

```sql
SELECT
    a.firstname,
    a.lastname,
    b.title
FROM authors AS a
RIGHT JOIN books AS b
    ON a.id = b.author_id;
```

---

# FULL OUTER JOIN

`FULL OUTER JOIN` retourne toutes les lignes des deux tables.

Les lignes sans correspondance apparaissent avec des valeurs `NULL`.

Exemple :

```sql
SELECT
    a.firstname,
    a.lastname,
    b.title
FROM authors AS a
FULL OUTER JOIN books AS b
    ON a.id = b.author_id;
```

---

# Alias

Les alias permettent de raccourcir les noms des tables et d'améliorer la lisibilité.

Exemple :

```sql
SELECT
    s.firstname,
    s.lastname,
    g.grade
FROM students AS s
INNER JOIN grades AS g
    ON s.id = g.student_id;
```

Ils deviennent particulièrement utiles lorsqu'une requête implique plusieurs tables.

---

# Organisation

```text
12-joins/
│
├── README.md
├── exercises.md
└── queries.sql
```

- **queries.sql** : toutes les requêtes réalisées durant le chapitre.
- **README.md** : résumé des notions et bonnes pratiques.

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- utiliser `INNER JOIN` pour récupérer les correspondances entre plusieurs tables ;
- utiliser `LEFT JOIN` afin de conserver toutes les lignes de la table de gauche ;
- utiliser `RIGHT JOIN` afin de conserver toutes les lignes de la table de droite ;
- utiliser `FULL OUTER JOIN` afin d'obtenir toutes les lignes des deux tables ;
- utiliser des alias (`AS`) pour simplifier les requêtes ;
- écrire des requêtes combinant plusieurs jointures.

---

# Bonnes pratiques

- Donner un alias aux tables (`AS`) afin d'améliorer la lisibilité.
- Nommer explicitement les colonnes dans le `SELECT`.
- Toujours préciser la condition de jointure avec `ON`.
- Choisir le type de jointure en fonction du résultat attendu.
- Préférer des noms de colonnes explicites grâce à `AS` lorsque cela améliore la compréhension.

---

# Ce qu'on verra ensuite

Le prochain chapitre approfondira les jointures avec :

- Self Join ;
- jointures multiples ;
- modèles relationnels plus complexes.

Ces techniques permettront d'interroger des bases de données comportant un grand nombre de tables liées.

---

# Résumé

Les jointures constituent l'un des concepts fondamentaux de SQL.

Grâce aux relations définies par les clés étrangères, elles permettent de réunir des informations réparties dans plusieurs tables afin de produire des résultats complets et cohérents.

La maîtrise des différents types de `JOIN` est indispensable pour travailler efficacement avec des bases de données relationnelles.