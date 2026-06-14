# Contact Manager

## Description

Mini projet de modélisation d'une application de gestion de contacts.

Objectifs :

- Stocker des contacts
- Gérer plusieurs numéros de téléphone par contact
- Gérer plusieurs adresses email par contact
- Organiser les contacts dans des groupes

---

## Tables

### contacts

| Colonne | Description |
|----------|-------------|
| id | Identifiant unique |
| firstname | Prénom |
| lastname | Nom |
| company | Entreprise ou organisation |
| created_at | Date de création |

### phones

| Colonne | Description |
|----------|-------------|
| id | Identifiant unique |
| contact_id | Référence au contact |
| phone_number | Numéro de téléphone |
| label | Mobile, bureau, maison |

### emails

| Colonne | Description |
|----------|-------------|
| id | Identifiant unique |
| contact_id | Référence au contact |
| email_address | Adresse email |
| label | Professionnel ou personnel |

### groups

| Colonne | Description |
|----------|-------------|
| id | Identifiant unique |
| name | Nom du groupe |
| created_at | Date de création |

### contact_groups

Table de liaison entre les contacts et les groupes.

| Colonne | Description |
|----------|-------------|
| contact_id | Référence au contact |
| group_id | Référence au groupe |

---

## Relations

contacts (1) → (N) phones

contacts (1) → (N) emails

contacts (N) ↔ (N) groups