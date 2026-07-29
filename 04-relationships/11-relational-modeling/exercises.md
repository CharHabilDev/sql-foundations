# Exercices

## Exercice 1 - Identifier les relations

Indiquer le type de relation pour chacun des cas suivants :

- Auteur → Livre : One-to-Many
- Étudiant → Cours : Many-to-Many
- Client → Commande : One-to-Many
- Personne → Passeport : One-to-One
- Département → Employés : One-to-Many

---

## Exercice 2 - One-to-One

Créer les tables :

- persons
- passports

Contraintes :

- une personne possède un seul passeport ;
- un passeport appartient à une seule personne.

---

## Exercice 3 - One-to-Many

Créer les tables :

- publishers
- books

Chaque livre appartient à un éditeur.

---

## Exercice 4 - Many-to-Many

Créer les tables :

- students
- courses
- enrollments

La table `enrollments` contient :

- student_id
- course_id

---

## Exercice 5 - Tester les contraintes

Essayer :

- une insertion valide ;
- une insertion avec une clé étrangère inexistante ;
- un doublon dans une relation One-to-One.

Observer les erreurs retournées par PostgreSQL.

---

## Exercice 6 - Modélisation

Concevoir le schéma relationnel d'une pharmacie contenant :

- catégories ;
- médicaments ;
- fournisseurs.

Identifier les clés primaires et les clés étrangères.