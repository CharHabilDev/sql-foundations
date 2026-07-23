/*
### Exercice 2

Afficher uniquement leurs noms.
*/ 

-- nom des étudiants
SELECT firstname, lastname
FROM students;

-- nom des enseignants
SELECT firstname, lastname
FROM teachers;

-- les salles
SELECT *
FROM classrooms;

/* 
### Exercice 3

Afficher uniquement : 
*/

-- les étudiants actifs
SELECT * 
FROM students
WHERE is_active = TRUE;

-- les étudiants inactifs
SELECT * 
FROM students
WHERE is_active = FALSE;

-- les enseignants actifs
SELECT * 
FROM teachers
WHERE is_active = TRUE;


/*
### Exercice 4

Modifier une adresse e-mail.
*/

UPDATE students
SET email = 'louis.lefebvre12@email.com'
WHERE id = 7;


/*
### Exercice 5

Désactiver un étudiant.
*/

SELECT *
FROM students
WHERE id = 3;

UPDATE students
SET is_active = FALSE
WHERE id = 3;

/*
### Exercice 6

Supprimer un étudiant.

*/

DELETE FROM students
WHERE id = 3;

SELECT *
FROM students
WHERE id = 3;