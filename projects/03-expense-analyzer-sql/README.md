# Projet 3 - Expense Analyzer SQL

## Objectif

Ce projet met en pratique l'ensemble des notions apprises au cours des trois premières phases du parcours PostgreSQL.

L'objectif est de créer une base de données permettant d'enregistrer des dépenses personnelles et d'effectuer des analyses statistiques à l'aide de SQL.

Aucune interface graphique n'est utilisée : toutes les opérations sont réalisées avec des requêtes SQL.

---

# Base de données

```
expense_analyzer_db
```

---

# Structure

```text
.
├── README.md
├── schema.sql
├── seed.sql
└── queries.sql
```

---

# Modèle de données

## Table `expenses`

| Colonne | Type | Description |
|---------|------|-------------|
| id | SERIAL | Identifiant |
| category | VARCHAR | Catégorie de la dépense |
| description | TEXT | Description |
| amount | NUMERIC | Montant |
| expense_date | DATE | Date de la dépense |

---

# Contraintes utilisées

- PRIMARY KEY
- NOT NULL
- CHECK
- DEFAULT

---

# Données

La base contient plusieurs dizaines de dépenses réparties sur plusieurs mois et différentes catégories :

- Food
- Transport
- Housing
- Health
- Education
- Entertainment
- Shopping
- Internet
- Electricity
- Water

Ces données permettent de réaliser des analyses variées.

---

# Requêtes réalisées

Le projet couvre l'ensemble des notions étudiées jusqu'à la phase 3.

## Lecture

- SELECT
- WHERE
- ORDER BY
- LIMIT

## Conditions avancées

- LIKE
- ILIKE
- IN
- BETWEEN

## Fonctions de dates

- CURRENT_DATE
- INTERVAL

## Fonctions de chaînes

- UPPER()
- LOWER()
- LENGTH()

## Fonctions d'agrégation

- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

## Groupements

- GROUP BY
- HAVING

---

# Tableau de bord

Le projet se termine par un tableau de bord statistique affichant notamment :

- nombre total de dépenses ;
- nombre de catégories ;
- montant total dépensé ;
- dépense moyenne ;
- plus petite dépense ;
- plus grosse dépense ;
- catégorie la plus utilisée ;
- catégorie représentant le plus grand montant ;
- dépense la plus récente ;
- dépense la plus ancienne.

---

# Compétences acquises

À la fin de ce projet, je suis capable de :

- concevoir une base de données simple ;
- insérer des données ;
- filtrer des enregistrements ;
- manipuler des dates et des chaînes de caractères ;
- produire des statistiques globales ;
- regrouper des données avec `GROUP BY` ;
- filtrer des groupes avec `HAVING` ;
- construire un tableau de bord statistique en SQL.

---

# Suite

Le prochain projet introduira les relations entre plusieurs tables et les jointures (`JOIN`), permettant de réaliser des analyses beaucoup plus riches à partir de données liées.