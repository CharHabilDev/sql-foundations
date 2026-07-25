\echo '========== AFFICHER =========='

\echo ''
\echo '------------------------------------'
\echo 'Tous les étudiants'
\echo '------------------------------------'
\echo ''
SELECT firstname, lastname
FROM students;

\echo ''
\echo '------------------------------------'
\echo 'Tous les enseignants'
\echo '------------------------------------'
\echo ''
SELECT firstname, lastname
FROM teachers;

\echo ''
\echo '------------------------------------'
\echo 'Étudiants actifs'
\echo '------------------------------------'
\echo ''
SELECT firstname, lastname, is_active
FROM students
WHERE is_active;

\echo ''
\echo '------------------------------------'
\echo 'Étudiants inactifs'
\echo '------------------------------------'
\echo ''
SELECT firstname, lastname, is_active
FROM students
WHERE NOT is_active;

\echo ''
\echo '-------------------------------------------------------'
\echo 'Étudiants (ID) ayant obtenu une note supérieure à 15'
\echo '-------------------------------------------------------'
\echo ''
SELECT student_id, grade
FROM grades
WHERE grade > 15;

\echo ''
\echo '-------------------------------------------------------'
\echo 'Étudiants (ID) ayant obtenu une note entre 10 et 15'
\echo '-------------------------------------------------------'
\echo ''
SELECT student_id, grade
FROM grades
WHERE grade BETWEEN 10 AND 15;

\echo ''
\echo '------------------------------------'
\echo 'Enseignant (ID) du cours Mathematics'
\echo '------------------------------------'
\echo ''
SELECT teacher_id, title
FROM courses
WHERE title = 'Mathematics';

\echo ''
\echo '------------------------------------'
\echo 'Les matières enseignées sans doublons'
\echo '------------------------------------'
\echo ''
SELECT DISTINCT title
FROM courses;

\echo ''
\echo '------------------------------------'
\echo 'Les 5 meilleures notes'
\echo '------------------------------------'
\echo ''
SELECT student_id, grade
FROM grades
ORDER BY grade DESC
LIMIT 5;

\echo ''
\echo '------------------------------------'
\echo 'Pagination du 3 ème au 7 ème étudiant'
\echo '------------------------------------'
\echo ''
SELECT firstname, lastname
FROM students
LIMIT 5
OFFSET 2;
