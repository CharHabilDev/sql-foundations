# Chapitre 2 – Les types de données (PostgreSQL)

## Objectifs

À la fin de ce chapitre, je suis capable de :

- Choisir un type de données adapté à une information.
- Comprendre la différence entre les principaux types PostgreSQL.
- Utiliser des valeurs par défaut (`DEFAULT`).
- Réfléchir à l'utilisation de `NOT NULL` selon le contexte métier.
- Concevoir une table en choisissant des types cohérents.

---

# Types étudiés

## Nombres entiers

| Type | Utilisation |
|-------|-------------|
| SMALLINT | Petits nombres |
| INTEGER / INT | Entiers classiques |
| BIGINT | Très grands entiers |

Exemples :

- âge
- quantité
- nombre d'étudiants
- capacité d'une salle

---

## Nombres décimaux

| Type | Utilisation |
|-------|-------------|
| NUMERIC(p,s) | Valeurs exactes (argent, notes, poids...) |

Exemples :

```sql
price NUMERIC(8,2)
weight NUMERIC(6,2)
rating NUMERIC(3,1)
```

Pourquoi utiliser `NUMERIC` ?

- pas d'erreur d'arrondi
- idéal pour les données financières
- idéal pour les mesures

---

## Texte

| Type | Utilisation |
|-------|-------------|
| VARCHAR(n) | Texte de longueur limitée |
| TEXT | Texte de longueur illimitée |

Exemples :

```sql
firstname VARCHAR(100)
email VARCHAR(150)
description TEXT
```

---

## Dates et heures

| Type | Utilisation |
|-------|-------------|
| DATE | Date uniquement |
| TIME | Heure uniquement |
| TIMESTAMP | Date + heure |

Valeurs par défaut utiles :

```sql
DEFAULT CURRENT_DATE
```

```sql
DEFAULT CURRENT_TIMESTAMP
```

---

## Booléen

```sql
BOOLEAN
```

Valeurs possibles :

- TRUE
- FALSE
- NULL (si autorisé)

Exemple :

```sql
is_active BOOLEAN NOT NULL DEFAULT TRUE
```

---

# NUMERIC(precision, scale)

Exemple :

```sql
NUMERIC(6,2)
```

- précision = 6 chiffres au total
- échelle = 2 chiffres après la virgule

Valeur maximale :

```
9999.99
```

---

# DEFAULT

Permet d'attribuer automatiquement une valeur lorsqu'elle n'est pas fournie.

Exemple :

```sql
balance NUMERIC(15,2) DEFAULT 0
```

```sql
is_active BOOLEAN DEFAULT TRUE
```

Le `DEFAULT` n'est utilisé que si la colonne est absente de l'INSERT.

---

# Réflexion sur NOT NULL

Ne pas mettre `NOT NULL` automatiquement.

Toujours se demander :

> Cette information est-elle obligatoirement connue lors de la création de l'enregistrement ?

Exemples :

✅ Obligatoire

- prénom
- nom
- email
- poids

Peut être inconnu

- date de naissance d'un animal trouvé
- description
- date de décès

`NULL` signifie :

> "information inconnue"

et non

> "information vide".

---

# Réflexion métier

Avant de choisir un type, se poser plusieurs questions.

## Cette donnée est-elle :

- un nombre ?
- un texte ?
- une date ?
- un vrai/faux ?

Ensuite :

- doit-elle toujours être présente ?
- une valeur par défaut est-elle logique ?
- faut-il limiter sa taille ?
- faudra-t-il une contrainte (`CHECK`, `UNIQUE`, etc.) plus tard ?

---

# Ce que je ne maîtrise pas encore

Les notions suivantes seront étudiées dans les prochains chapitres :

- CHECK
- FOREIGN KEY
- Relations entre tables
- Table de liaison
- Arrays PostgreSQL
- Types personnalisés

---

# Mini-projet

Création des tables :

- students
- teachers
- classrooms

Objectifs :

- choisir les bons types
- utiliser DEFAULT lorsque pertinent
- décider quand utiliser NOT NULL
- préparer une base cohérente sans encore utiliser les relations

---

# Erreurs fréquentes

❌ Utiliser TEXT partout.

❌ Utiliser INTEGER pour des prix.

❌ Mettre NOT NULL sur toutes les colonnes.

❌ Utiliser UNIQUE sans réfléchir au métier.

❌ Choisir un type sans réfléchir aux valeurs réelles.

---

# À retenir

Un bon schéma ne consiste pas seulement à faire fonctionner PostgreSQL.

Il doit représenter correctement la réalité du métier.

Le choix des types est la première étape d'une bonne modélisation.