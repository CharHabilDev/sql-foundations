# PostgreSQL Learning Roadmap

## Objectif

Construire progressivement des compétences en PostgreSQL, depuis les bases du langage SQL jusqu'au développement d'applications web utilisant PostgreSQL comme système de gestion de base de données.

---
    
## Vue d'ensemble

| Phase | Objectif |
|--------|----------|
| Phase 1 | Fondations SQL |
| Phase 2 | Requêtes avancées |
| Phase 3 | Analyse des données |
| Phase 4 | Relations et jointures |
| Phase 5 | SQL avancé |
| Phase 6 | PostgreSQL professionnel |
| Phase 7 | Fonctionnalités PostgreSQL |
| Phase 8 | PostgreSQL avec Python |
| Phase 9 | PostgreSQL et développement Web |

---


## 📘 Phase 1 - Fondations SQL

### Chapitre 1 - Bases de données et tables

- Introduction à PostgreSQL
- Installation de PostgreSQL
- psql
- pgAdmin 
- DBeaver
- CREATE DATABASE
- CREATE TABLE
- ALTER TABLE
- DROP TABLE

### Chapitre 2 - Types de données

- INTEGER
- BIGINT
- NUMERIC
- VARCHAR
- TEXT
- BOOLEAN
- DATE
- TIMESTAMP
- SERIAL

### Chapitre 3 - CRUD

- INSERT
- SELECT
- UPDATE
- DELETE
 
### Chapitre 4 - Contraintes

- PRIMARY KEY
- FOREIGN KEY (introduction)
- UNIQUE
- NOT NULL
- CHECK
- DEFAULT

### Chapitre 5 - Lecture de données

- SELECT
- WHERE
- AND
- OR
- NOT
- DISTINCT
- ORDER BY
- LIMIT
- OFFSET

### 🎯 Projet 1

```text
Student Manager
```

---

## 📘 Phase 2 - Requêtes avancées

### Chapitre 6 - Conditions avancées

- LIKE
- ILIKE
- IN
- BETWEEN
- IS NULL

### Chapitre 7 - Fonctions de dates

- CURRENT_DATE
- CURRENT_TIMESTAMP
- NOW()
- INTERVAL

### Chapitre 8 - Fonctions de chaînes

- LOWER()
- UPPER()
- LENGTH()
- SUBSTRING()
- CONCAT()

### 🎯 Projet 2

```text
Library Manager
```

---

## 📘 Phase 3 -  Analyse des données

### Chapitre 9 - Fonctions d'agrégation

- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()

### Chapitre 10 - Groupements

- GROUP BY
- HAVING

### 🎯 Projet 3

```text
Expense Analyzer SQL
```

---

## 📘 Phase 4 - Relations et jointures

### Chapitre 11 - Modélisation relationnelle

- One-to-One
- One-to-Many
- Many-to-Many
- FOREIGN KEY

### Chapitre 12 - Jointures

- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN

### Chapitre 13 - Jointures avancées

- Self Join
- Jointures multiples

### 🎯 Projet 4

```text
Pharmacy Stock Simulator
```

Tables :

```text
medicines
categories
suppliers
stock_movements
```

---

## 📘 Phase 5 - SQL avancé

### Chapitre 14 - Fonctions conditionnelles

- CASE
- COALESCE
- NULLIF

### Chapitre 15 - Vues

- CREATE VIEW
- CREATE OR REPLACE VIEW
- Mise à jour des vues (notions)

### Chapitre 16 - Sous-requêtes

- Sous-requêtes simples
- Sous-requêtes corrélées

### Chapitre 17 - Expressions de table communes (CTE)

- WITH
- Plusieurs CTE
- CTE récursifs (introduction)
 
### 🎯 Projet 5

```text
Sales Analytics Dashboard
```

---

## 📘 Phase 6 - PostgreSQL professionnel

### Chapitre 18 - Index

- CREATE INDEX
- Index uniques
- Index composites
- DROP INDEX

### Chapitre 19 - Analyse des performances

- EXPLAIN
- EXPLAIN ANALYZE

### Chapitre 20 - Transactions

```sql
BEGIN;
COMMIT;
ROLLBACK;
SAVEPOINT;
```

### Chapitre 21 - Sécurité

- Users
- Roles
- GRANT
- REVOKE

### Chapitre 22 - Sauvegarde et restauration

- pg_dump
- pg_restore
- sauvegarde d'une base
- sauvegarde d'une table

---

## 📘 Phase 7 - Fonctionnalités PostgreSQL

### Chapitre 23 - JSON

- JSON
- JSONB

### Chapitre 24 - Fonctions stockées

- CREATE FUNCTION
- Paramètres
- Valeurs de retour
- Langage PL/pgSQL (introduction)

### Chapitre 25 - Triggers

- CREATE TRIGGER
- BEFORE
- AFTER

---

## 📘 Phase 8 - PostgreSQL avec Python

### Chapitre 26 - psycopg

- Connexion
- SELECT
- INSERT
- UPDATE
- DELETE

### Chapitre 27 - Transactions Python

- Commit
- Rollback
- Gestion des erreurs

### 🎯 Projet 6

```text
Pharmacy Stock Manager
```

Version PostgreSQL complète.

---

## 📘 Phase 9 - PostgreSQL et développement Web

### Chapitre 28 - SQLAlchemy

- ORM
- Modèles
- Relations

### Chapitre 29 - Flask + PostgreSQL

- Connexion à la base
- CRUD web

### Chapitre 30 - API REST

- Endpoints
- Intégration PostgreSQL

### Chapitre 31 - Authentification

- Utilisateurs
- Sessions
- Permissions

### 🎯 Projet Final

```text
Medika (ou PharmaFinder)
```

---
