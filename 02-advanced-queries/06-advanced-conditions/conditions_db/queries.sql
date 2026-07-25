\echo ''
\echo '========================='
\echo 'Exercice'

\echo ''
\echo '========================='
\echo 'Exercice 1 - LIKE'
\echo '========================='
\echo ''

\echo '     -- afficher les étudiants dont le nom commence par "D" ;'
\echo ''
SELECT firstname, lastname
FROM students
WHERE lastname LIKE 'D%';

\echo '-- afficher les étudiants dont le prénom se termine par "id" ;'
\echo ''
SELECT firstname, lastname
FROM students
WHERE firstname LIKE '%id';

\echo '     -- afficher les enseignants dont le nom contient "e" ;'
\echo ''
SELECT firstname, lastname
FROM teachers
WHERE lastname LIKE '%e%';

\echo '     -- afficher les cours contenant le mot "Math".'
\echo ''
SELECT *
FROM courses
WHERE title LIKE '%Math%';


\echo ''
\echo '========================='
\echo 'Exercice 2 - ILIKE'
\echo '========================='

\echo '     -- rechercher un cours nommé "mathematics" sans tenir compte de la casse ;'
\echo ''
SELECT *
FROM courses
WHERE title ILIKE '%math%';

\echo '     -- rechercher les étudiants dont le nom contient "an", quelle que soit la casse ;'
\echo ''
SELECT firstname, lastname
FROM students
WHERE lastname ILIKE '%an%';

\echo '     -- rechercher les enseignants dont le prénom contient "MA".'
\echo ''
SELECT firstname, lastname
FROM teachers
WHERE firstname ILIKE '%MA%';



\echo ''
\echo '========================='
\echo 'Exercice 3 - IN'
\echo '========================='

\echo ''
\echo '     -- afficher les cours de Mathematics, Physics et English ;'
\echo ''
SELECT *
FROM courses
WHERE title IN (
    'Mathematics', 
    'Physics', 
    'English'
);

\echo '     -- afficher les étudiants portant les matricules STU001, STU004 et STU009 ;'
\echo ''
SELECT matricule, firstname, lastname
FROM students
WHERE matricule IN (
    'STU001',
    'STU004',
    'STU009'
);

\echo '     -- afficher les notes appartenant aux étudiants 1, 3 et 5.'
\echo ''
SELECT student_id, grade
FROM grades
WHERE student_id IN ('1', '3', '5');


\echo ''
\echo '========================='
\echo 'Exercice 4 - BETWEEN'
\echo '========================='

\echo '     -- afficher les notes comprises entre 10 et 15 ;'
\echo ''
SELECT student_id, grade
FROM grades
WHERE grade BETWEEN 10 AND 15;

\echo '     -- afficher les étudiants nés entre le 1er janvier 2004 et le 31 décembre 2004 ;'
\echo ''
SELECT firstname, lastname, birthdate
FROM students
WHERE birthdate 
BETWEEN '2004-01-01' AND '2004-12-31'; 


\echo ''
\echo '========================='
\echo 'Exercice 5 - IS NULL'
\echo '========================='

/*Modifier temporairement quelques données afin de créer des valeurs NULL, 
puis écrire les requêtes permettant de :*/

\echo 'UTILISATION DE LA TABLE school_db'

\echo ''
\echo '     -- afficher les étudiants sans numéro de téléphone ;' 
\echo ''
SELECT firstname, lastname, phone_number
FROM students
WHERE phone_number IS NULL;

\echo '     -- afficher les enseignants dont l adresse e-mail est NULL ;'
\echo ''
SELECT firstname, lastname, email
FROM teachers 
WHERE email IS NULL;


\echo ''
\echo '=================================================='
\echo 'Exercice 6 - Combiner plusieurs conditions'
\echo '=================================================='

\echo ''
\echo '     -- afficher les étudiants actifs dont le prénom commence par "D" ;'
\echo ''
SELECT  firstname, lastname, is_active
FROM students
WHERE is_active AND lastname LIKE 'D%';

\echo '     -- afficher les notes comprises entre 15 et 20 pour les étudiants 1, 2 et 3 ;'
\echo ''
SELECT  student_id, grade
FROM grades
WHERE grade BETWEEN 15 AND 20 AND student_id IN ('1', '2', '3') ;

\echo '     -- afficher les cours contenant "Comp" ou "Math" ;'
\echo ''
SELECT *
FROM courses 
WHERE title LIKE 'Comp%' OR title LIKE 'Math%';

\echo '     -- afficher les étudiants nés entre 2003 et 2005, triés par date de naissance ;'
\echo ''
SELECT firstname, lastname, birthdate
FROM students
WHERE birthdate BETWEEN '2003-01-01' AND '2005-12-31'  
ORDER BY birthdate ASC;

\echo '     -- afficher les cinq premières notes comprises entre 12 et 20.'
\echo ''
SELECT id, grade 
FROM grades 
WHERE grade BETWEEN 12 AND 20
ORDER BY grade DESC
LIMIT 5;