\echo ''
\echo '==========================='
\echo 'Exercice 1 - LOWER()'
\echo '==========================='
\echo ''

\echo '      -- afficher tous les prénoms des étudiants en minuscules ;'
SELECT LOWER(firstname) AS lower_firstname
FROM students;

\echo '      -- afficher tous les noms des enseignants en minuscules ;'
SELECT LOWER(lastname) AS lower_lastname
FROM teachers;

\echo '      -- afficher les titres des cours en minuscules.'
SELECT LOWER(title) AS lower_title
FROM courses;


\echo ''
\echo '==========================='
\echo 'Exercice 2 - UPPER()'
\echo '==========================='
\echo ''

\echo '      -- afficher les prénoms des étudiants en majuscules ;'
SELECT UPPER(firstname) AS upper_firstname
FROM students;

\echo '      -- afficher les noms des enseignants en majuscules ;'
SELECT UPPER(lastname) AS upper_lastname
FROM teachers;

\echo '      -- afficher les titres des cours en majuscules.'
SELECT UPPER(title) AS upper_title
FROM courses;


\echo ''
\echo '==========================='
\echo 'Exercice 3 - LENGTH()'
\echo '==========================='
\echo ''

\echo '      -- afficher le prénom de chaque étudiant ainsi que sa longueur ;'
SELECT firstname, LENGTH(firstname)
FROM students;

\echo '      -- afficher les titres des cours et leur longueur ;'
SELECT title, LENGTH(title)
FROM courses;

\echo '      -- afficher les enseignants dont le prénom contient plus de 5 caractères.'
SELECT firstname, LENGTH(firstname)
FROM teachers
WHERE LENGTH(firstname) > 5;


\echo ''
\echo '==========================='
\echo 'Exercice 4 - SUBSTRING()'
\echo '==========================='
\echo ''

\echo '      -- afficher les trois premières lettres des prénoms des étudiants ;'
SELECT SUBSTRING(firstname FROM 1 FOR 3)
FROM students;

\echo '      -- afficher les quatre premières lettres des noms des enseignants ;'
SELECT SUBSTRING(lastname FROM 1 FOR 4)
FROM teachers;

\echo '      -- afficher les deux premiers caractères des matricules.'
SELECT SUBSTRING(matricule FROM 1 FOR 2)
FROM students;


\echo ''
\echo '==========================='
\echo 'Exercice 5 - CONCAT()'
\echo '==========================='
\echo ''

\echo '      -- afficher le nom complet des étudiants ;' 
SELECT CONCAT(firstname , ' ' , lastname) AS full_name
FROM students;

\echo '      -- afficher le nom complet des enseignants ;'
SELECT CONCAT(firstname , ' ' , lastname) AS full_name
FROM teachers;

\echo '      -- afficher une phrase du type : ```Alice Martin - STU001```'
SELECT CONCAT(firstname , ' ' , lastname, ' - ', matricule)
FROM students;

\echo '      -- afficher une phrase du type : ```Physics (Teacher ID : 2)```'
SELECT CONCAT(title , ' (Teacher ID : ' , teacher_id, ')')
FROM courses;


\echo ''
\echo '============================================'
\echo 'Exercice 6 - Combiner plusieurs fonctions'
\echo '============================================'
\echo ''

\echo '      -- afficher les noms complets des étudiants en majuscules ;'
SELECT UPPER(CONCAT(firstname , ' ' , lastname)) -- SELECT CONCAT(UPPER(firstname) , ' ' , UPPER(lastname))
FROM students;

\echo '      -- afficher les trois premières lettres des noms des enseignants en minuscules ;'
SELECT SUBSTRING(LOWER(lastname) FROM 1 FOR 3)
FROM teachers;

\echo '      -- afficher les étudiants dont le prénom contient exactement cinq caractères ;'
SELECT matricule, firstname
FROM students
WHERE LENGTH(firstname) = 5;

\echo '      -- afficher les matricules suivis du nom complet de l étudiant ;'
SELECT CONCAT(matricule, ' - ', firstname, ' ', lastname)
FROM students;

\echo '      -- afficher les cours triés par longueur de leur titre.'
SELECT title
FROM courses
ORDER BY LENGTH(title) DESC;