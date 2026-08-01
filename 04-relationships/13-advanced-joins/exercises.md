# Exercices

## Exercice 1 - Self Join

Créer une base de données `company_db`.

Créer une table `employees` contenant :

- id
- firstname
- lastname
- position
- manager_id

`manager_id` référence `employees(id)`.

Insérer quelques employés et leurs responsables.

Écrire les requêtes permettant de :

- afficher chaque employé avec son responsable ;
- afficher les employés n'ayant aucun responsable ;
- afficher les responsables sans utiliser leur identifiant.

---

## Exercice 2 - Jointures multiples

Dans **student_manager_db**, écrire les requêtes permettant de :

- afficher le nom complet de l'étudiant, le cours et la note ;
- afficher le nombre de cours suivis par étudiant ;
- afficher la moyenne de chaque étudiant ;
- afficher les étudiants ayant une moyenne supérieure à 15.

---

## Exercice 3 - Jointures multiples

Dans **library_manager_db**, écrire les requêtes permettant de :

- afficher le livre, son auteur et l'emprunteur ;
- afficher tous les livres jamais empruntés ;
- afficher le nombre d'emprunts par livre ;
- afficher le nombre d'emprunts par auteur ;
- afficher les auteurs dont les livres ont été empruntés au moins deux fois.

---

## Exercice 4 - Plusieurs JOIN + GROUP BY

Écrire les requêtes permettant de :

- compter le nombre d'étudiants par cours ;
- calculer la moyenne des notes par cours ;
- compter le nombre de livres par auteur ;
- calculer le nombre total d'emprunts par emprunteur.