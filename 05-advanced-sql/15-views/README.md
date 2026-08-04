# Chapitre 15 - Vues

## Objectif

Apprendre à créer et utiliser des vues (`VIEW`) afin de simplifier les requêtes SQL et de réutiliser des requêtes complexes.

À la fin de ce chapitre, je suis capable de :

- créer une vue ;
- modifier une vue existante ;
- utiliser une vue comme une table ;
- comprendre les limites des vues modifiables.

---

# Notions étudiées

- CREATE VIEW
- CREATE OR REPLACE VIEW
- Mise à jour des vues (notions)

---

# Qu'est-ce qu'une vue ?

Une vue est une requête SQL enregistrée dans la base de données.

Contrairement à une table, elle ne stocke pas les données. Chaque fois qu'une vue est interrogée, PostgreSQL exécute automatiquement la requête qui la définit.

Les vues permettent de :

- simplifier les requêtes complexes ;
- masquer la complexité des jointures ;
- réutiliser une même requête dans plusieurs rapports ;
- limiter les colonnes exposées aux utilisateurs.

---

# CREATE VIEW

Une vue est créée à partir d'une requête `SELECT`.

Exemple :

```sql
CREATE VIEW medicines_with_categories AS
SELECT
    m.name,
    c.name AS category,
    m.price
FROM medicines AS m
INNER JOIN categories AS c
    ON m.category_id = c.id;
```

La vue peut ensuite être utilisée comme une table :

```sql
SELECT *
FROM medicines_with_categories;
```

---

# CREATE OR REPLACE VIEW

Cette instruction permet de modifier une vue existante sans avoir à la supprimer.

Exemple :

```sql
CREATE OR REPLACE VIEW medicines_complete AS
SELECT
    m.name,
    c.name AS category,
    s.name AS supplier,
    m.price,
    m.stock,
    m.expiration_date
FROM medicines AS m
INNER JOIN categories AS c
    ON m.category_id = c.id
INNER JOIN suppliers AS s
    ON m.supplier_id = s.id;
```

---

# Vues avec agrégats

Une vue peut également contenir des fonctions d'agrégation.

Exemple :

```sql
CREATE VIEW category_statistics AS
SELECT
    c.name,
    COUNT(*) AS number_medicines,
    SUM(m.stock) AS total_stock,
    AVG(m.price) AS average_price
FROM medicines AS m
INNER JOIN categories AS c
    ON m.category_id = c.id
GROUP BY
    c.id,
    c.name;
```

Ces vues sont particulièrement utiles pour les tableaux de bord.

---

# Mise à jour des vues

Toutes les vues ne sont pas modifiables.

En règle générale :

✅ Vue simple :

```sql
SELECT *
FROM categories;
```

Les opérations `INSERT`, `UPDATE` et `DELETE` sont généralement possibles.

❌ Vue complexe :

- JOIN
- GROUP BY
- HAVING
- fonctions d'agrégation

Ces vues sont généralement en lecture seule.

---

# Organisation

```text
15-views/
│
├── README.md
├── exercises.md
├── views.sql
└── queries.sql
```

- **views.sql** : création des vues.
- **queries.sql** : requêtes utilisant les vues.

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- créer une vue avec `CREATE VIEW` ;
- modifier une vue avec `CREATE OR REPLACE VIEW` ;
- interroger une vue comme une table ;
- créer des vues contenant des jointures ;
- créer des vues contenant des agrégats ;
- comprendre les limites des vues modifiables.

---

# Bonnes pratiques

- Donner un nom explicite aux vues.
- Regrouper toutes les vues dans un fichier `views.sql`.
- Éviter `SELECT *` dans les vues destinées à être réutilisées.
- Utiliser les vues pour simplifier les requêtes répétitives.
- Réserver les vues aux besoins métier plutôt qu'aux requêtes temporaires.

---

# Ce qu'on verra ensuite

Le prochain chapitre introduira les **sous-requêtes**.

Elles permettront d'utiliser le résultat d'une requête à l'intérieur d'une autre pour réaliser des analyses plus avancées.

---

# Résumé

Les vues permettent d'enregistrer des requêtes SQL afin de les réutiliser comme des tables virtuelles.

Elles améliorent la lisibilité des requêtes, facilitent la création de rapports et constituent un outil essentiel dans les applications utilisant PostgreSQL.