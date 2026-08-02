# Projet 4 - Pharmacy Stock Simulator

## Objectif

Mettre en pratique les notions étudiées au cours des quatre premières phases de PostgreSQL en développant une base de données simulant la gestion du stock d'une pharmacie.

Ce projet permet de manipuler :

- les relations entre plusieurs tables ;
- les jointures ;
- les fonctions d'agrégation ;
- les regroupements ;
- les filtres SQL.

---

# Base de données

```text
pharmacy_stock_db
```

---

# Schéma relationnel

```text
Categories
      │
      │ 1
      │
      │ N
Medicines
      │
      │ N
      │
      │ 1
Suppliers
```

---

# Tables

## Categories

- id
- name
- description

---

## Suppliers

- id
- name
- phone_number
- email
- address

---

## Medicines

- id
- name
- dosage
- price
- stock
- expiration_date
- category_id
- supplier_id

---

# Fonctionnalités réalisées

## Consultation

- afficher tous les médicaments ;
- afficher toutes les catégories ;
- afficher tous les fournisseurs.

---

## Filtrage

- médicaments avec un faible stock ;
- médicaments expirant avant une date donnée ;
- recherche par catégorie ;
- recherche par fournisseur.

---

## Agrégation

- nombre de médicaments ;
- stock total ;
- prix moyen ;
- médicament le plus cher ;
- médicament le moins cher.

---

## Groupements

- nombre de médicaments par catégorie ;
- nombre de médicaments par fournisseur ;
- stock total par catégorie.

---

## HAVING

- catégories contenant plusieurs médicaments ;
- fournisseurs proposant plusieurs médicaments.

---

## Jointures

- médicament + catégorie ;
- médicament + fournisseur ;
- médicament + catégorie + fournisseur.

---

## LEFT JOIN

- catégories sans médicament ;
- fournisseurs sans médicament.

---

## Dashboard

Le projet génère un tableau de bord statistique contenant notamment :

- nombre total de médicaments ;
- nombre de catégories ;
- nombre de fournisseurs ;
- stock total ;
- prix moyen ;
- médicament le plus cher ;
- médicament le moins cher ;
- catégorie contenant le plus de médicaments ;
- fournisseur proposant le plus de médicaments.

---

# Structure du projet

```text
pharmacy-stock-simulator/
│
├── README.md
├── schema.sql
├── seed.sql
└── queries.sql
```

---

# Concepts SQL utilisés

- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- CHECK
- DEFAULT

- SELECT
- WHERE
- ORDER BY
- LIMIT

- LIKE
- ILIKE
- BETWEEN
- IN
- IS NULL

- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

- GROUP BY
- HAVING

- INNER JOIN
- LEFT JOIN

---

# Ce que j'ai appris

À travers ce projet, j'ai appris à :

- concevoir une base de données relationnelle complète ;
- relier plusieurs tables avec des clés étrangères ;
- écrire des requêtes utilisant plusieurs jointures ;
- produire des statistiques grâce aux fonctions d'agrégation ;
- regrouper des données avec `GROUP BY` et les filtrer avec `HAVING` ;
- construire un tableau de bord SQL à partir des données de la base.

---

# Conclusion

Ce projet marque la fin des quatre premières phases de mon apprentissage de PostgreSQL.

Il regroupe l'ensemble des notions fondamentales du SQL relationnel et constitue une base solide avant d'aborder les fonctionnalités avancées de PostgreSQL telles que les fonctions conditionnelles, les sous-requêtes, les CTE, les vues et l'optimisation des requêtes.