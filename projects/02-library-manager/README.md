# Library Manager

## Présentation

Library Manager est le projet de fin de la phase 2 de mon apprentissage de PostgreSQL.

L'objectif est de concevoir une base de données permettant de gérer une bibliothèque et de mettre en pratique les notions étudiées au cours des deux premières phases.

Ce projet permet de gérer :

- les auteurs ;
- les livres ;
- les emprunteurs ;
- les emprunts.

Il sert également de support pour écrire des requêtes SQL de plus en plus avancées.

---

# Objectifs

- Concevoir une base de données relationnelle.
- Mettre en œuvre les clés étrangères.
- Garantir l'intégrité des données grâce aux contraintes.
- Insérer des données réalistes.
- Manipuler et filtrer les données avec SQL.
- Utiliser les fonctions de dates et de chaînes de caractères.

---

# Structure de la base de données

Le projet est composé de quatre tables.

## authors

Contient les informations des auteurs.

- identifiant
- prénom
- nom
- date de naissance

---

## books

Contient les livres disponibles dans la bibliothèque.

- identifiant
- titre
- ISBN
- date de publication
- quantité disponible
- auteur

Chaque livre est associé à un auteur grâce à une clé étrangère.

---

## borrowers

Contient les personnes pouvant emprunter des livres.

- identifiant
- prénom
- nom
- e-mail
- date de naissance

---

## loans

Enregistre les emprunts des livres.

Chaque emprunt contient :

- un emprunteur ;
- un livre ;
- une date d'emprunt ;
- une date de retour prévue ;
- une date de retour effective.

---

# Contraintes utilisées

Le projet utilise les contraintes suivantes :

- `PRIMARY KEY`
- `FOREIGN KEY`
- `NOT NULL`
- `UNIQUE`
- `DEFAULT`
- `CHECK`

Ces contraintes garantissent la cohérence des données.

---

# Structure du projet

```text
library-manager/
│
├── README.md
├── schema.sql
├── seed.sql
└── queries.sql
```

- **schema.sql** : création des tables.
- **seed.sql** : insertion des données.
- **queries.sql** : exemples de requêtes SQL.

---

# Concepts SQL utilisés

## Création de tables

- `CREATE TABLE`

## Contraintes

- `PRIMARY KEY`
- `FOREIGN KEY`
- `NOT NULL`
- `UNIQUE`
- `DEFAULT`
- `CHECK`

## Manipulation des données

- `INSERT INTO`

## Lecture des données

- `SELECT`
- `WHERE`
- `ORDER BY`
- `LIMIT`
- `OFFSET`
- `DISTINCT`

## Conditions avancées

- `LIKE`
- `ILIKE`
- `IN`
- `BETWEEN`
- `IS NULL`

## Fonctions de dates

- `CURRENT_DATE`
- `CURRENT_TIMESTAMP`
- `NOW()`
- `INTERVAL`

## Fonctions de chaînes

- `LOWER()`
- `UPPER()`
- `LENGTH()`
- `SUBSTRING()`
- `CONCAT()`

---

# Requêtes réalisées

Le projet contient notamment des requêtes permettant de :

- afficher tous les auteurs ;
- afficher tous les livres ;
- rechercher un livre par son titre ;
- rechercher des livres avec `LIKE` et `ILIKE` ;
- afficher les livres disponibles ;
- rechercher des livres publiés sur une période donnée ;
- afficher les livres empruntés et ceux encore en cours d'emprunt ;
- manipuler les titres avec les fonctions de chaînes ;
- trier les livres selon différents critères.

---

# Ce que j'ai appris

Grâce à ce projet, je suis capable de :

- concevoir une base de données plus complète ;
- utiliser plusieurs clés étrangères ;
- appliquer des contraintes adaptées au métier ;
- manipuler les dates avec PostgreSQL ;
- transformer des chaînes de caractères directement dans les requêtes ;
- écrire des requêtes plus expressives grâce aux conditions avancées.

---

# Limites actuelles

Certaines informations ne peuvent pas encore être affichées directement.

Par exemple :

- le nom de l'auteur d'un livre ;
- le nom de l'emprunteur ayant emprunté un livre ;
- la liste des livres actuellement empruntés avec leur emprunteur.

Ces requêtes nécessitent les **jointures (`JOIN`)**, qui seront étudiées dans une phase ultérieure.

---

# Améliorations futures

Ce projet évoluera avec les prochains chapitres.

Les prochaines fonctionnalités utiliseront notamment :

- les fonctions d'agrégation (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`) ;
- `GROUP BY` et `HAVING` ;
- les jointures (`INNER JOIN`, `LEFT JOIN`, etc.) ;
- les sous-requêtes ;
- les vues (`VIEW`) ;
- les index ;
- les transactions.

---

# Conclusion

Library Manager marque la fin de la deuxième phase de mon apprentissage de PostgreSQL.

Ce projet consolide les bases des requêtes SQL en combinant la création de tables, les contraintes, le filtrage avancé, les fonctions de dates et les fonctions de chaînes.

Il servira de base pour les prochains chapitres, où la base de données sera enrichie avec des analyses, des jointures et des fonctionnalités plus avancées.