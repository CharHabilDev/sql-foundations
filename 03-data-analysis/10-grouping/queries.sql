\echo 'UITILISATION DES DB student_manager et library_manager_db'

\echo ''
\echo '===================================='
\echo 'Exercice 1 - GROUP BY avec COUNT()'
\echo '===================================='
\echo ''

\echo '     -- compter les livres par auteur ;'
SELECT 
    author_id,
    COUNT(*)
FROM books
GROUP BY author_id;

\echo '     -- compter les étudiants selon leur statut (`is_active`) ;'
SELECT 
    is_active,
    COUNT(*)
FROM students
GROUP BY is_active;

\echo '     -- compter les emprunts par emprunteur.'
SELECT 
    borrower_id,
    COUNT(*)
FROM loans
GROUP BY borrower_id;


\echo ''
\echo '================================='
\echo 'Exercice 2 - GROUP BY avec SUM()'
\echo '================================='
\echo ''

\echo '     -- calculer la quantité totale de livres par auteur ;'
SELECT 
    author_id, 
    SUM(quantity)
FROM books
GROUP BY author_id;

\echo '     -- calculer le total des notes par étudiant.'
SELECT student_id, SUM(grade)
FROM grades
GROUP BY student_id
ORDER BY SUM(grade) DESC;


\echo ''
\echo '==================================='
\echo 'Exercice 3 - GROUP BY avec AVG()'
\echo '==================================='
\echo ''

\echo '     -- calculer la moyenne des notes par étudiant ;'
SELECT 
    student_id, 
    AVG(grade) AS average_grade
FROM grades
GROUP BY student_id
ORDER BY AVG(grade) DESC;

\echo '     -- calculer la moyenne des notes par cours.'
SELECT course_id, AVG(grade) AS average_grade
FROM grades
GROUP BY course_id;


\echo ''
\echo '==========================================='
\echo 'Exercice 4 - GROUP BY avec MIN() et MAX()'
\echo '==========================================='
\echo ''

\echo '     -- afficher la première date d emprunt de chaque emprunteur ;'

SELECT 
    borrower_id,
    MIN(borrowed_at) 
FROM loans
GROUP BY borrower_id;

\echo '     -- afficher la dernière date d emprunt de chaque emprunteur.'
SELECT 
    borrower_id,
    MAX(borrowed_at) 
FROM loans
GROUP BY borrower_id;

\echo ''
\echo '==========================='
\echo 'Exercice  5 - HAVING'
\echo '==========================='
\echo ''

\echo '     -- afficher les auteurs possédant au moins deux livres ;'
SELECT 
    author_id,
    COUNT(*) AS number_books
FROM books
GROUP BY author_id
HAVING COUNT(*) >= 2;

\echo '     -- afficher les étudiants dont la moyenne est supérieure ou égale à 15 ;'
SELECT student_id,
    AVG(grade)
FROM grades
GROUP BY student_id
HAVING AVG(grade) > 15;

\echo '     -- afficher les emprunteurs ayant effectué au moins deux emprunts.'
SELECT 
    borrower_id,
    COUNT(*)
FROM loans
GROUP BY borrower_id
HAVING COUNT(*) >= 2 ;


\echo ''
\echo '=================================='
\echo 'Exercice 6 - GROUP BY + ORDER BY'
\echo '=================================='
\echo ''

\echo '     -- afficher les auteurs classés par nombre de livres décroissant ;'
SELECT 
    author_id,
    COUNT(*)
FROM books
GROUP BY author_id
ORDER BY COUNT(*) DESC;

\echo '     -- afficher les emprunteurs classés par nombre d emprunts décroissant ;'
SELECT 
    borrower_id,
    COUNT(*)
FROM loans
GROUP BY borrower_id
ORDER BY COUNT(*) DESC;

\echo '     -- afficher les cours classés par moyenne décroissante.'
SELECT 
    course_id,
    AVG(grade)
FROM grades
GROUP BY course_id
ORDER BY AVG(grade) DESC;


\echo ''
\echo '============================================'
\echo 'Exercice 7 - GROUP BY + HAVING + ORDER BY'
\echo '============================================'
\echo ''

\echo '     -- afficher les auteurs ayant au moins deux livres, classés par nombre de livres ;'
SELECT 
    author_id,
    COUNT(*)
FROM books
GROUP BY author_id
HAVING COUNT(*) >= 2
ORDER BY COUNT(*) DESC;

\echo '     -- afficher les emprunteurs ayant réalisé au moins deux emprunts ;'
SELECT 
    borrower_id,
    COUNT(*)
FROM loans
GROUP BY borrower_id
HAVING COUNT(*) >= 2 ;

\echo '     -- afficher les cours dont la moyenne est supérieure à 12.'
SELECT 
    course_id,
    AVG(grade)
FROM grades
GROUP BY course_id
HAVING AVG(grade) >= 12;



\echo ''
\echo '========================================='
\echo 'Mini-projet - Library Statistics Dashboard'
\echo '========================================='
\echo ''

SELECT 
    author_id,
    COUNT(*) AS number_book,
    SUM(quantity) total_quantity
FROM books
GROUP BY author_id
ORDER BY total_quantity DESC;

\echo '     Nombre demprunts par emprunteur'
SELECT 
    borrower_id,
    COUNT(*)
FROM loans
GROUP BY borrower_id
ORDER BY borrower_id ASC;

\echo '     Nombre détudiants actifs / inactifs'
SELECT 
    is_active,
    COUNT(*)
FROM students
GROUP BY is_active;

\echo '     Nombre de livres par année de publication'
-- À revoir lorsque les fonctions de dates avancées seront étudiées.