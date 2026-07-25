# Student Manager

## Présentation

Student Manager est le projet de fin de la phase 1 de mon apprentissage de SQL avec PostgreSQL.

L'objectif est de mettre en pratique toutes les notions étudiées jusqu'à présent en concevant une base de données simple permettant de gérer des étudiants, des enseignants, des cours et les notes obtenues par les étudiants.

---

# Objectifs

- Concevoir une base de données relationnelle.
- Créer plusieurs tables liées entre elles.
- Définir les types de données adaptés.
- Utiliser les contraintes pour garantir l'intégrité des données.
- Insérer des données réalistes.
- Écrire des requêtes SQL pour consulter les informations.

---

# Fonctionnalités

Le projet permet de gérer :

- les étudiants ;
- les enseignants ;
- les cours ;
- les notes des étudiants.

---

# Structure de la base de données

Le projet est composé de quatre tables.

## students

Contient les informations des étudiants.

- identifiant
- matricule
- prénom
- nom
- e-mail
- date de naissance
- date d'inscription
- statut actif

---

## teachers

Contient les informations des enseignants.

- identifiant
- prénom
- nom
- e-mail
- date d'embauche
- statut actif

---

## courses

Contient les différents cours proposés.

Chaque cours est associé à un enseignant grâce à une clé étrangère.

---

## grades

Contient les notes obtenues par les étudiants dans chaque cours.

Cette table relie :

- un étudiant ;
- un cours ;
- une note comprise entre 0 et 20.

---

# Contraintes utilisées

Le projet utilise plusieurs contraintes SQL :

- `PRIMARY KEY`
- `FOREIGN KEY`
- `NOT NULL`
- `UNIQUE`
- `DEFAULT`
- `CHECK`

Ces contraintes garantissent la cohérence des données enregistrées.

---

# Fichiers du projet

```text
student-manager/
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

Au cours de ce projet, les notions suivantes ont été mises en pratique :

## Création

- CREATE TABLE

## Contraintes

- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- UNIQUE
- DEFAULT
- CHECK

## Insertion

- INSERT INTO

## Lecture

- SELECT
- WHERE
- AND
- OR
- NOT
- BETWEEN
- DISTINCT
- ORDER BY
- LIMIT
- OFFSET

---

# Ce que j'ai appris

Grâce à ce projet, je suis capable de :

- modéliser une base de données simple ;
- créer des tables liées entre elles ;
- utiliser des clés étrangères ;
- protéger les données avec des contraintes ;
- insérer des données cohérentes ;
- écrire des requêtes permettant de rechercher, filtrer, trier et paginer les données.

---

# Améliorations futures

Ce projet évoluera au fil de mon apprentissage.

Les prochaines fonctionnalités utiliseront notamment :

- les filtres avancés (`LIKE`, `ILIKE`, `IN`, `IS NULL`) ;
- les fonctions de dates ;
- les fonctions de chaînes ;
- les fonctions d'agrégation (`COUNT`, `SUM`, `AVG`, `MIN`, `MAX`) ;
- `GROUP BY` et `HAVING` ;
- les jointures (`JOIN`) ;
- les sous-requêtes.

---

# Conclusion

Ce projet marque la fin de la première phase de mon apprentissage de SQL.

Il constitue une base solide sur laquelle les prochains chapitres viendront progressivement ajouter des fonctionnalités plus avancées afin de construire des requêtes de plus en plus puissantes.