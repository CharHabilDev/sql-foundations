# Projet 5 - Sales Analytics Dashboard

## Objectif

Mettre en pratique l'ensemble des notions apprises durant la Phase 5 en développant un tableau de bord d'analyse des ventes.

Ce projet exploite une base de données représentant une boutique en ligne avec ses clients, produits, catégories et commandes.

---

# Base de données

**sales_analytics_db**

---

# Tables

- customers
- categories
- products
- orders
- order_items

---

# Relations

- Un client possède plusieurs commandes.
- Une commande contient plusieurs produits.
- Un produit appartient à une catégorie.
- Une catégorie possède plusieurs produits.

---

# Fonctionnalités réalisées

## Lecture des données

- Liste des produits
- Liste des clients
- Liste des commandes
- Commandes terminées
- Commandes annulées

---

## Fonctions d'agrégation

- Nombre de clients
- Nombre de commandes
- Nombre de produits
- Chiffre d'affaires
- Panier moyen

---

## Groupements

- Ventes par catégorie
- Ventes par produit
- Commandes par client
- Chiffre d'affaires par ville

---

## HAVING

- Catégories ayant vendu plus de 10 produits
- Clients ayant passé au moins trois commandes

---

## Jointures

- Commande + client
- Commande + produit
- Produit + catégorie
- Client + commandes

---

## Fonctions conditionnelles

Utilisation de :

- CASE
- COALESCE

---

## Sous-requêtes

- Produits plus chers que la moyenne
- Clients ayant dépensé plus que la moyenne
- Catégorie possédant le prix moyen le plus élevé

---

## Common Table Expressions (CTE)

Utilisation de plusieurs CTE pour produire des statistiques intermédiaires avant la requête finale.

---

## Vues

Création des vues :

- sales_details
- customer_orders
- category_sales

---

# Dashboard

Le projet se termine par un tableau de bord affichant notamment :

- Nombre de clients
- Nombre de commandes
- Nombre de produits
- Nombre de catégories
- Chiffre d'affaires total
- Panier moyen
- Produit le plus vendu
- Produit générant le plus de chiffre d'affaires
- Catégorie la plus rentable
- Meilleur client
- Ville générant le plus de ventes
- Nombre de commandes terminées
- Nombre de commandes en attente
- Nombre de commandes annulées

---

# Compétences acquises

À travers ce projet, j'ai consolidé l'utilisation de :

- SELECT
- WHERE
- GROUP BY
- HAVING
- ORDER BY
- LIMIT
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN
- Fonctions d'agrégation
- CASE
- COALESCE
- Sous-requêtes
- CTE (`WITH`)
- CREATE VIEW
- CREATE OR REPLACE VIEW

---

# Structure

```text
sales-analytics-dashboard/
├── schema.sql
├── seed.sql
├── queries.sql
└── README.md
```

---

# Conclusion

Ce projet clôture la Phase 5 de la feuille de route PostgreSQL. Il rassemble l'ensemble des notions avancées étudiées jusque-là dans un cas pratique réaliste, en mettant l'accent sur l'analyse de données et la production d'indicateurs métier.