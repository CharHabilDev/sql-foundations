## Exercice 1 - Créer une base de données

Crée une base de données nommée :

```text
library_db
```

Puis vérifie qu'elle existe.

---

## Exercice 2 - Créer une table simple

Dans `library_db`, crée une table :

```text
books
```

avec les colonnes :

- id
- title
- author

Ne réfléchis pas encore aux contraintes avancées.

---

## Exercice 3 - Créer plusieurs tables

Crée les tables :

```text
students
courses
teachers
```

et les colonnes pertinentes.

L'objectif est d'apprendre à traduire un besoin métier en structure de table.

---

## Exercice 4 - Modifier une table

À partir d'une table existante :

- ajouter une colonne ;
- renommer une colonne ;
- supprimer une colonne.

Tu découvriras alors `ALTER TABLE`.

---

## Exercice 5 - Construire un mini schéma

Contexte :

Une pharmacie souhaite stocker :

- les médicaments ;
- les fournisseurs ;
- les catégories.

Crée uniquement les tables.

Pas besoin de relations pour l'instant.

---

## Exercice 6 - Corriger un schéma

Imagine que tu as créé :

```text
medicines
```

puis que tu réalises qu'il manque :

```text
expiration_date
```

Modifie la table sans la supprimer.

---

## Exercice 7 - Suppression

Créer :

```text
test_table
```

puis :

- supprimer la table ;
- la recréer.

Objectif : comprendre `DROP TABLE`.

---

## Exercice 8 - Projet de modélisation

Sans écrire de SQL au début.

Dessine les tables pour :

```text
Contact Manager
```

Tu dois identifier :

- quelles tables existent ;
- quelles colonnes elles contiennent.

Puis seulement après, les créer dans PostgreSQL.

---

Pour ton niveau, je ferais surtout les exercices **3**, **5** et **8**.

Créer une table avec trois colonnes est vite compris. La vraie compétence est :

> "On me donne un problème métier, quelles tables dois-je créer ?"

C'est cette compétence qui te servira plus tard pour PharmaFinder, Medika ou n'importe quelle application. Beaucoup de débutants savent écrire `CREATE TABLE`. Beaucoup moins savent déterminer quelles tables doivent exister avant même d'écrire la première ligne de SQL. C'est là que commence réellement la conception de bases de données.

Petit rappel utile : en informatique comme ailleurs, prendre le temps de bien concevoir au départ évite souvent beaucoup de corrections plus tard. Une idée que l'on retrouve aussi dans l'enseignement islamique : réfléchir avant d'agir épargne bien des regrets après coup.
