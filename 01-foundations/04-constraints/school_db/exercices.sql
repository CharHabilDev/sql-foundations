/*
## Exercice 7 - ALTER TABLE

À partir de la table `students`, ajouter progressivement :

- une contrainte CHECK sur `average_grade` (entre 0 et 20) ;
- une valeur par défaut sur `average_grade` ;
- une nouvelle colonne `phone_number`.

Observer les modifications apportées à la structure de la table.
*/

-- une contrainte CHECK sur `average_grade`
ALTER TABLE students
ADD CONSTRAINT ck_students_average_grade 
CHECK (average_grade BETWEEN 0 AND 20);

-- une valeur par défaut sur `average_grade` 
ALTER TABLE students
ALTER COLUMN average_grade 
SET DEFAULT 0.00;

-- une nouvelle colonne `phone_number`.
ALTER TABLE students
ADD COLUMN phone_number VARCHAR(20); -- une contrainte


/*
# Mini-projet

Améliorer la base **school_db** en ajoutant des contraintes adaptées.

Par exemple :

## students

- Vérifier que `average_grade` est comprise entre 0 et 20.
- Vérifier que l'e-mail reste unique.
- Ajouter une valeur par défaut lorsque c'est pertinent.

## teachers

- Vérifier que le salaire (si ajouté) est positif.
- Vérifier que l'e-mail est unique.
- Ajouter des valeurs par défaut si nécessaire.

## classrooms

- Vérifier que la capacité est supérieure à 0.
- Rendre le numéro de salle unique.

Ne pas modifier inutilement le modèle de données. 
Ajouter uniquement les contraintes qui améliorent l'intégrité de la base.
*/


-- ajout des contraintes pour capacity dans la table classrooms
-- Check
ALTER TABLE classrooms
ADD CONSTRAINT ck_classrooms_capacity
CHECK (capacity > 0);
