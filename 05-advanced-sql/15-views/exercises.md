# Exercices

## Exercice 1 - CREATE VIEW

Créer les vues suivantes :

- medicines_with_categories
- medicines_with_suppliers
- medicines_complete

Puis afficher leur contenu.

---

## Exercice 2 - CREATE OR REPLACE VIEW

Modifier la vue `medicines_complete` afin d'ajouter :

- expiration_date
- stock

---

## Exercice 3 - Utiliser les vues

Écrire les requêtes permettant de :

- afficher tous les médicaments via une vue ;
- filtrer les médicaments dont le stock est inférieur à 20 ;
- trier les médicaments par prix décroissant ;
- rechercher les médicaments d'une catégorie donnée.

---

## Exercice 4 - Vues avec agrégats

Créer une vue affichant :

- catégorie ;
- nombre de médicaments ;
- stock total ;
- prix moyen.

Puis interroger cette vue.

---

## Exercice 5 - Mise à jour des vues

Créer une vue simple basée uniquement sur la table `categories`.

Tester :

- INSERT
- UPDATE
- DELETE

Observer le comportement.

Puis tenter les mêmes opérations sur une vue contenant un `JOIN`.