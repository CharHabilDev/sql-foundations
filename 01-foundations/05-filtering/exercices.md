# Exercices - Chapitre 5 : Lecture de données

## Exercice 1 - Découvrir SELECT

À partir de la table `students`, écrire les requêtes permettant de :

- afficher toutes les colonnes ;
- afficher uniquement les prénoms ;
- afficher les prénoms et les noms ;
- afficher les adresses e-mail.

---

## Exercice 2 - Filtrer avec WHERE

Écrire les requêtes permettant de :

- afficher les étudiants actifs ;
- afficher les étudiants inactifs ;
- afficher les étudiants ayant une moyenne supérieure à 15 ;
- afficher les étudiants ayant une moyenne inférieure à 10 ;
- afficher les enseignants dont la matière est "Math".

---

## Exercice 3 - Utiliser AND

Écrire les requêtes permettant de :

- afficher les étudiants actifs ayant une moyenne supérieure ou égale à 15 ;
- afficher les étudiants actifs ayant une moyenne comprise entre 10 et 15 ;
- afficher les enseignants actifs enseignant les Mathématiques.

---

## Exercice 4 - Utiliser OR

Écrire les requêtes permettant de :

- afficher les étudiants ayant une moyenne inférieure à 8 ou supérieure à 18 ;
- afficher les enseignants enseignant les Mathématiques ou la Physique ;
- afficher les salles ayant une capacité inférieure à 20 ou supérieure à 80.

---

## Exercice 5 - Utiliser NOT

Écrire les requêtes permettant de :

- afficher les étudiants qui ne sont pas actifs ;
- afficher les enseignants qui n'enseignent pas les Mathématiques ;
- afficher les salles dont la capacité n'est pas supérieure à 30.

---

## Exercice 6 - DISTINCT

Écrire les requêtes permettant de :

- afficher toutes les matières enseignées sans doublons ;
- afficher toutes les capacités de salles sans doublons ;
- afficher les différents statuts des étudiants (`is_active`) sans doublons.

---

## Exercice 7 - ORDER BY

Écrire les requêtes permettant de :

- afficher les étudiants par ordre alphabétique du nom ;
- afficher les étudiants par moyenne décroissante ;
- afficher les enseignants par date d'embauche ;
- afficher les salles de la plus grande à la plus petite capacité.

---

## Exercice 8 - LIMIT

Écrire les requêtes permettant de :

- afficher les 5 premiers étudiants ;
- afficher les 3 premières salles ;
- afficher les 2 enseignants les plus récemment embauchés.

---

## Exercice 9 - OFFSET

Écrire les requêtes permettant de :

- afficher les étudiants de la 6ᵉ à la 10ᵉ ligne ;
- afficher les 5 enseignants suivants après les 5 premiers ;
- afficher les salles de la 3ᵉ à la 5ᵉ ligne.

---

## Exercice 10 - Combiner plusieurs clauses

Écrire les requêtes permettant de :

- afficher les étudiants actifs ayant une moyenne supérieure à 12, triés par moyenne décroissante ;
- afficher les 5 meilleurs étudiants actifs ;
- afficher les enseignants actifs triés par ordre alphabétique ;
- afficher les salles ayant une capacité supérieure à 30, triées par capacité décroissante ;
- afficher les 3 étudiants ayant les plus faibles moyennes.