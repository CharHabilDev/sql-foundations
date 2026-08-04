# Chapitre 14 - Fonctions conditionnelles

## Objectif

Apprendre à utiliser les fonctions conditionnelles de PostgreSQL afin d'adapter les résultats des requêtes en fonction de certaines conditions.

À la fin de ce chapitre, je suis capable de :

- classer des données avec `CASE` ;
- remplacer les valeurs `NULL` avec `COALESCE` ;
- utiliser `NULLIF` pour éviter certaines erreurs ou modifier le comportement d'une requête ;
- combiner ces fonctions avec les agrégats, les jointures et les regroupements.

---

# Notions étudiées

- CASE
- COALESCE
- NULLIF

---

# CASE

`CASE` permet d'évaluer une ou plusieurs conditions et de retourner une valeur différente selon le résultat.

Exemple :

```sql
SELECT
    name,
    price,
    CASE
        WHEN price < 5 THEN 'Cheap'
        WHEN price <= 15 THEN 'Affordable'
        ELSE 'Expensive'
    END AS price_category
FROM medicines;
```

Applications :

- classer des produits selon leur prix ;
- déterminer un niveau de stock ;
- afficher un statut personnalisé.

---

# COALESCE

`COALESCE()` retourne la première valeur non `NULL` parmi les valeurs fournies.

Exemple :

```sql
SELECT
    name,
    COALESCE(description, 'No description')
FROM categories;
```

Applications :

- remplacer un texte manquant ;
- afficher une valeur par défaut ;
- améliorer la lisibilité des rapports.

---

# NULLIF

`NULLIF(a, b)` retourne `NULL` lorsque `a = b`, sinon retourne `a`.

Exemple :

```sql
SELECT
    SUM(stock) / NULLIF(COUNT(stock), 0)
FROM medicines;
```

Applications :

- éviter une division par zéro ;
- transformer certaines valeurs en `NULL` ;
- simplifier certains calculs.

---

# Combiner plusieurs fonctions

Les fonctions conditionnelles peuvent être combinées avec :

- `JOIN`
- `GROUP BY`
- `HAVING`
- `COUNT`
- `SUM`
- `AVG`
- `MIN`
- `MAX`

afin de produire des rapports plus riches.

---

# Organisation

```text
14-conditional-functions/
│
├── README.md
├── exercises.md
└── queries.sql
```

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- utiliser `CASE` pour créer des catégories personnalisées ;
- remplacer des valeurs `NULL` grâce à `COALESCE` ;
- utiliser `NULLIF` pour rendre les calculs plus sûrs ;
- combiner plusieurs fonctions conditionnelles dans une même requête ;
- construire des rapports SQL plus lisibles et plus robustes.

---

# Bonnes pratiques

- Utiliser `CASE` pour rendre les résultats plus explicites.
- Utiliser `COALESCE` uniquement lorsqu'une valeur par défaut est pertinente.
- Utiliser `NULLIF` pour éviter les divisions par zéro.
- Donner un alias explicite aux colonnes calculées.
- Préférer `CURRENT_DATE` aux conversions inutiles lorsqu'on compare des dates.

---

# Ce qu'on verra ensuite

Le prochain chapitre introduira les **sous-requêtes**.

Elles permettront d'utiliser le résultat d'une requête à l'intérieur d'une autre afin d'écrire des analyses plus avancées.

---

# Résumé

Les fonctions conditionnelles enrichissent les résultats des requêtes SQL.

Grâce à `CASE`, `COALESCE` et `NULLIF`, il est possible de créer des catégories, gérer les valeurs manquantes et sécuriser certains calculs sans modifier les données stockées dans la base.