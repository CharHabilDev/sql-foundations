\echo ''
\echo '========================='
\echo 'Exercice 1 - SELECT'
\echo '========================='

-- afficher toutes les colonnes ;
SELECT * 
FROM students;

-- afficher uniquement les prénoms ;
SELECT firstname
FROM students;

-- afficher les prénoms et les noms ;
SELECT firstname, lastname
FROM students;

-- afficher les adresses e-mail.
SELECT email 
FROM students;


\echo ''
\echo '========================='
\echo 'Exercice 2 - WHERE'
\echo '========================='

-- afficher les étudiants actifs ;
SELECT *
FROM students
WHERE is_active;

-- afficher les étudiants inactifs ;
SELECT *
FROM students
WHERE is_active = FALSE;

-- afficher les étudiants ayant une moyenne supérieure à 15 ;
SELECT *
FROM students
WHERE average_grade > 15;

-- afficher les étudiants ayant une moyenne inférieure à 10 ;
SELECT * 
FROM students
WHERE average_grade < 10;

-- afficher les enseignants dont la matière est "Math".
SELECT *
FROM teachers
WHERE subject = 'Mathematics';


\echo ''
\echo '========================='
\echo 'Exercice 3 - AND'
\echo '========================='

-- afficher les étudiants actifs ayant une moyenne supérieure ou égale à 15 ;
SELECT *
FROM students
WHERE is_active AND average_grade >= 15;

-- afficher les étudiants actifs ayant une moyenne comprise entre 10 et 15 ;
SELECT *
FROM students
WHERE is_active AND average_grade >= 10 AND average_grade <= 15;

-- afficher les enseignants actifs enseignant les Mathématiques.
SELECT *
FROM teachers
WHERE is_active 
AND subject = 'Mathematics';


\echo ''
\echo '========================='
\echo 'Exercice 4 - OR'
\echo '========================='

-- afficher les étudiants ayant une moyenne inférieure à 8 ou supérieure à 18 ;
SELECT * 
FROM students
WHERE average_grade < 8 
OR average_grade > 18;

-- afficher les enseignants enseignant les Mathématiques ou la Physique ;
SELECT *
FROM teachers
WHERE subject = 'Physics' 
OR subject = 'Mathematics';

-- afficher les salles ayant une capacité inférieure à 20 ou supérieure à 80.
SELECT * 
FROM classrooms
WHERE capacity < 20 OR capacity > 80;


\echo ''
\echo '========================='
\echo 'Exercice 5 - NOT'
\echo '========================='

-- afficher les étudiants qui ne sont pas actifs ;
SELECT *
FROM students
WHERE NOT is_active;

-- afficher les enseignants qui n'enseignent pas les Mathématiques ;
SELECT *
FROM teachers
WHERE NOT (subject = 'Mathematics');

-- afficher les salles dont la capacité n'est pas supérieure à 30.
SELECT * 
FROM classrooms
WHERE NOT capacity > 30;


\echo ''
\echo '========================='
\echo 'Exercice 6 - DISTINCT'
\echo '========================='

-- afficher toutes les matières enseignées sans doublons ;
SELECT DISTINCT subject
FROM teachers;

-- afficher toutes les capacités de salles sans doublons ;
SELECT DISTINCT capacity
FROM classrooms;

-- afficher les différents statuts des étudiants (`is_active`) sans doublons.
SELECT DISTINCT is_active
FROM students;


\echo ''
\echo '========================='
\echo 'Exercice 7 - ORDER BY'
\echo '========================='

-- afficher les étudiants par ordre alphabétique du nom ;
SELECT *
FROM students
ORDER BY lastname ASC;

-- afficher les étudiants par moyenne décroissante ;
SELECT *
FROM students
ORDER BY average_grade DESC;

-- afficher les enseignants par date d'embauche ;
SELECT *
FROM teachers
ORDER BY hired_at ASC;

-- afficher les salles de la plus grande à la plus petite capacité.
SELECT * 
FROM classrooms
ORDER BY capacity DESC;


\echo ''
\echo '========================='
\echo 'Exercice 8 - LIMIT'
\echo '========================='

-- afficher les 5 premiers étudiants ;
SELECT *
FROM students
LIMIT 5;

-- afficher les 3 premières salles ;
SELECT *
FROM classrooms
LIMIT 3;

-- afficher les 2 enseignants les plus récemment embauchés.
SELECT *
FROM teachers
ORDER BY hired_at DESC
LIMIT 2;


\echo ''
\echo '========================='
\echo 'Exercice 9 - OFFSET'
\echo '========================='

-- ignorer les 3 premiers étudiants ;
SELECT *
FROM students
OFFSET 3;

-- afficher les étudiants de la 6ᵉ à la 10ᵉ ligne ;
SELECT *
FROM students
LIMIT 5 OFFSET 5;

-- afficher les 5 enseignants suivants après les 5 premiers ;
SELECT *
FROM teachers
LIMIT 5 OFFSET 5;

-- afficher les salles de la 3ᵉ à la 5ᵉ ligne
SELECT *
FROM classrooms
LIMIT 3 OFFSET 2;


\echo ''
\echo '==========================================='
\echo 'Exercice 10 - Combiner plusieurs clauses'
\echo '==========================================='

-- afficher les étudiants actifs ayant une moyenne supérieure à 12, triés par moyenne décroissante ;
SELECT * 
FROM students
WHERE is_active AND average_grade > 12
ORDER BY average_grade DESC;

-- afficher les 5 meilleurs étudiants actifs ;
SELECT *
FROM students
WHERE is_active
ORDER BY average_grade DESC
LIMIT 5;

-- afficher les enseignants actifs triés par ordre alphabétique ;
SELECT *
FROM teachers
WHERE is_active
ORDER BY firstname ASC;

-- afficher les salles ayant une capacité supérieure à 30, triées par capacité décroissante ;
SELECT *
FROM classrooms
WHERE capacity > 30
ORDER BY capacity DESC;

-- afficher les 3 étudiants ayant les plus faibles moyennes.
SELECT *
FROM students
ORDER BY average_grade ASC
LIMIT 3;