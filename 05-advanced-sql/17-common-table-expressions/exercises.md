# Exercices

## Exercice 1 - WITH

Écrire les requêtes permettant de :

- créer une CTE contenant les médicaments dont le prix dépasse 15 € ;
- créer une CTE contenant les médicaments ayant un stock inférieur à 20 ;
- afficher les résultats de ces CTE.

---

## Exercice 2 - WITH + GROUP BY

Créer une CTE calculant :

- le nombre de médicaments par catégorie ;
- le stock total par catégorie ;
- le prix moyen par catégorie.

Puis afficher les résultats.

---

## Exercice 3 - Plusieurs CTE

Créer deux CTE :

- `stock_summary`
- `price_summary`

Puis les réunir dans une requête finale affichant :

- catégorie ;
- stock total ;
- prix moyen.

---

## Exercice 4 - Remplacer une sous-requête

Réécrire une requête du chapitre précédent utilisant une sous-requête en utilisant une CTE.

Comparer les deux versions.

---

## Exercice 5 - CTE récursif

Créer une CTE récursive affichant :

1
2
3
...
10

Observer le fonctionnement.