# III. Exercices 

## Exercice 1

Associe le type PostgreSQL le plus adapté aux données suivantes.

| Donnée            | Type |
| ----------------- | ---- |
| Nom               | ?    |
| Âge               | ?    |
| Prix              | ?    |
| Description       | ?    |
| Date de naissance | ?    |
| Actif             | ?    |
| Quantité en stock | ?    |
| Heure d'ouverture | ?    |

---

## Exercice 2

Créer une table :

```text
products
```

avec :

- id
- name
- description
- price
- quantity
- created_at

Choisis toi-même les types.

---

## Exercice 3

Créer une table :

```text
employees
```

avec :

- id
- firstname
- lastname
- salary
- hire_date
- is_active

---

## Exercice 4

Créer une table :

```text
movies
```

avec :

- id
- title
- duration_minutes
- release_date
- rating
- description

---

## Exercice 5

Créer une table :

```text
bank_accounts
```

avec :

- id
- owner_name
- balance
- opened_at
- is_blocked

---

## Exercice 6

Créer une table :

```text
animals
```

avec :

- id
- name
- species
- weight
- birth_date
- vaccinated

---

## Exercice 7 (Réflexion)

Pour chaque situation, explique pourquoi tu choisis ce type.

Par exemple :

```text
Pourquoi VARCHAR et pas TEXT ?

Pourquoi NUMERIC et pas REAL ?

Pourquoi DATE et pas TIMESTAMP ?

Pourquoi INTEGER et pas VARCHAR ?
```

---

## Mini-projet

Créer le schéma d'une base :

```text
School Database
```

avec :

- students
- teachers
- classrooms

L'objectif n'est pas encore les relations.

Le but est uniquement de choisir les **types PostgreSQL** les plus adaptés pour chaque colonne.

---

## Ce que nous n'aborderons pas encore

Même si PostgreSQL propose beaucoup d'autres types (`UUID`, `ENUM`, tableaux, types géométriques, etc.), je les laisserais de côté pour le moment.

Je limiterais ce chapitre aux types que tu utiliseras dans **95 %** de tes projets :

- `SMALLINT`
- `INTEGER`
- `BIGINT`
- `SERIAL`
- `NUMERIC`
- `VARCHAR`
- `TEXT`
- `BOOLEAN`
- `DATE`
- `TIME`
- `TIMESTAMP`

Une fois ces types maîtrisés, les autres s'apprennent beaucoup plus facilement. C'est une meilleure stratégie que d'essayer de mémoriser les dizaines de types proposés par PostgreSQL dès le départ.
