# Exercices - Chapitre 4 : Contraintes

## Objectif

Apprendre à protéger les données en utilisant les contraintes PostgreSQL.

Les contraintes garantissent que seules des données valides peuvent être enregistrées dans la base de données.

---

## Exercice 1 - PRIMARY KEY

Créer une table `categories` contenant :

- id
- name

Contraintes :

- `id` est la clé primaire.
- `name` est obligatoire.

---

## Exercice 2 - UNIQUE

Créer une table `users` contenant :

- id
- username
- email
- created_at

Contraintes :

- `username` doit être unique.
- `email` doit être unique.
- `created_at` possède une valeur par défaut.

Tester ensuite :

- deux utilisateurs avec le même username ;
- deux utilisateurs avec la même adresse e-mail.

Observer les erreurs retournées par PostgreSQL.

---

## Exercice 3 - NOT NULL

Créer une table `books`.

Colonnes :

- id
- title
- author
- publication_date

Contraintes :

- le titre est obligatoire ;
- l'auteur est obligatoire.

Tester ensuite une insertion sans titre.

---

## Exercice 4 - DEFAULT

Créer une table `tasks`.

Colonnes :

- id
- title
- completed
- created_at

Contraintes :

- `completed` vaut `FALSE` par défaut ;
- `created_at` prend automatiquement la date et l'heure actuelles.

Insérer plusieurs tâches sans préciser ces colonnes.

Observer les valeurs créées automatiquement.

---

## Exercice 5 - CHECK

Créer une table `products`.

Colonnes :

- id
- name
- price
- stock

Contraintes :

- le prix doit être supérieur à 0 ;
- le stock doit être supérieur ou égal à 0.

Tester plusieurs insertions invalides.

---

## Exercice 6 - Plusieurs contraintes

Créer une table `employees`.

Colonnes :

- id
- firstname
- lastname
- email
- salary
- is_active

Contraintes :

- PRIMARY KEY
- NOT NULL
- UNIQUE
- DEFAULT
- CHECK

Essayer ensuite plusieurs insertions incorrectes pour vérifier que chaque contrainte fonctionne.

---

## Exercice 7 - ALTER TABLE

À partir de la table `students`, ajouter progressivement :

- une contrainte CHECK sur `average_grade` (entre 0 et 20) ;
- une valeur par défaut sur `average_grade` ;
- une nouvelle colonne `phone_number`.

Observer les modifications apportées à la structure de la table.

---

## Exercice 8 - Introduction aux FOREIGN KEY

Créer deux tables :

- departments
- employees

Chaque employé appartient à un département.

Ajouter une clé étrangère reliant les deux tables.

Tester :

- une insertion valide ;
- une insertion avec un département inexistant.

Observer l'erreur retournée par PostgreSQL.

---

# Mini-projet

Améliorer la base **school_db** en ajoutant des contraintes adaptées.

Par exemple :

## students

- Vérifier que `average_grade` est comprise entre 0 et 20.
- Vérifier que l'e-mail reste unique.
- Ajouter une valeur par défaut lorsque c'est pertinent.

## teachers

- Vérifier que le salaire (si ajouté) est positif.
- Vérifier que l'e-mail est unique.
- Ajouter des valeurs par défaut si nécessaire.

## classrooms

- Vérifier que la capacité est supérieure à 0.
- Rendre le numéro de salle unique.

Ne pas modifier inutilement le modèle de données. Ajouter uniquement les contraintes qui améliorent l'intégrité de la base.

---

## Compétences travaillées

- PRIMARY KEY
- UNIQUE
- NOT NULL
- DEFAULT
- CHECK
- FOREIGN KEY (introduction)
- ALTER TABLE