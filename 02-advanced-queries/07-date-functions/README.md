# Chapitre 7 - Fonctions de dates

## Objectif

Les bases de données manipulent très souvent des informations liées au temps : date de création d'un compte, date d'inscription, date d'embauche, date d'une commande, etc.

Ce chapitre présente les principales fonctions permettant d'obtenir la date actuelle et d'effectuer des calculs sur les dates.

À la fin de ce chapitre, je suis capable de :

- récupérer la date actuelle ;
- récupérer la date et l'heure actuelles ;
- effectuer des calculs avec les dates ;
- ajouter ou retirer une durée ;
- filtrer des données à partir de dates.

---

# Notions étudiées

- `CURRENT_DATE`
- `CURRENT_TIMESTAMP`
- `NOW()`
- `INTERVAL`

---

# CURRENT_DATE

Retourne la date actuelle.

```sql
SELECT CURRENT_DATE;
```

Exemple de résultat :

```text
2026-07-26
```

---

# CURRENT_TIMESTAMP

Retourne la date et l'heure actuelles.

```sql
SELECT CURRENT_TIMESTAMP;
```

Exemple :

```text
2026-07-26 15:42:08.453281+01
```

---

# NOW()

Retourne également la date et l'heure actuelles.

```sql
SELECT NOW();
```

Dans PostgreSQL, `NOW()` est équivalent à `CURRENT_TIMESTAMP`.

On peut le vérifier :

```sql
SELECT NOW() = CURRENT_TIMESTAMP;
```

Résultat :

```text
t
```

---

# INTERVAL

`INTERVAL` représente une durée.

Il permet d'ajouter ou de soustraire du temps à une date.

## Ajouter des jours

```sql
SELECT CURRENT_DATE + INTERVAL '7 days';
```

---

## Ajouter des mois

```sql
SELECT CURRENT_DATE + INTERVAL '2 months';
```

---

## Ajouter des années

```sql
SELECT CURRENT_DATE + INTERVAL '1 year';
```

---

## Retirer des jours

```sql
SELECT CURRENT_DATE - INTERVAL '10 days';
```

---

## Retirer des semaines

```sql
SELECT CURRENT_DATE - INTERVAL '2 weeks';
```

---

# Utiliser les dates dans une requête

Les fonctions de dates peuvent être utilisées dans une clause `WHERE`.

Exemple :

```sql
SELECT *
FROM students
WHERE enrolled_at >= NOW() - INTERVAL '30 days';
```

Cette requête affiche les étudiants inscrits au cours des trente derniers jours.

---

# Trier des dates

Les colonnes de type `DATE` ou `TIMESTAMP` peuvent être triées avec `ORDER BY`.

Du plus ancien au plus récent :

```sql
SELECT *
FROM students
ORDER BY birthdate ASC;
```

Du plus récent au plus ancien :

```sql
SELECT *
FROM students
ORDER BY enrolled_at DESC;
```

---

# Bonnes pratiques

- Utiliser `CURRENT_DATE` lorsque seule la date est nécessaire.
- Utiliser `CURRENT_TIMESTAMP` ou `NOW()` lorsque l'heure est également importante.
- Utiliser `INTERVAL` pour effectuer des calculs sur les dates.
- Éviter de comparer directement un `TIMESTAMP` avec `CURRENT_TIMESTAMP` lorsqu'on souhaite simplement vérifier la date du jour. Les heures, minutes et secondes doivent également correspondre, ce qui est rarement le cas.

---

# Ce que j'ai appris

À la fin de ce chapitre, je suis capable de :

- récupérer la date actuelle ;
- récupérer la date et l'heure actuelles ;
- ajouter ou retirer des jours, semaines, mois ou années ;
- filtrer des données selon une période ;
- trier des résultats par date.

---

# Résumé

Les fonctions de dates permettent de manipuler facilement les informations temporelles dans PostgreSQL.

Elles sont particulièrement utiles pour :

- afficher la date du jour ;
- calculer des échéances ;
- rechercher des données récentes ;
- effectuer des calculs de durée ;
- trier des enregistrements chronologiquement.

Ces fonctions seront réutilisées dans de nombreux projets, notamment pour gérer les utilisateurs, les commandes, les rendez-vous, les paiements ou les historiques d'activité.