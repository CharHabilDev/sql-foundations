# Exercices

## Exercice 1 - CASE

Écrire les requêtes permettant de :

- classer les médicaments selon leur prix :
  - Cheap (< 5)
  - Affordable (5 à 15)
  - Expensive (> 15)
- afficher le niveau de stock :
  - Low
  - Medium
  - High
- afficher le statut d'expiration :
  - Expired
  - Valid

---

## Exercice 2 - COALESCE

Modifier temporairement quelques données afin de créer des valeurs `NULL`, puis écrire les requêtes permettant de :

- afficher une description par défaut ;
- afficher une adresse de fournisseur par défaut ;
- afficher une date d'expiration par défaut.

---

## Exercice 3 - NULLIF

Écrire les requêtes permettant de :

- transformer un stock égal à 0 en `NULL` ;
- éviter une division par zéro avec `NULLIF()` ;
- comparer deux colonnes avec `NULLIF()`.

---

## Exercice 4 - Combiner plusieurs fonctions

Écrire les requêtes permettant de :

- utiliser `CASE` et `COALESCE` dans la même requête ;
- utiliser `CASE` avec `GROUP BY` ;
- utiliser `NULLIF` avec une fonction d'agrégation.