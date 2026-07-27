\echo 'UITILISATION DES DB student_manager et library_manager_db'

\echo ''
\echo '==========================='
\echo 'Exercice 1 - COUNT()'
\echo '==========================='
\echo ''

\echo '     -- compter tous les étudiants ;'
SELECT COUNT(id) AS number_students
FROM students;

\echo '     -- compter les enseignants ;'
SELECT COUNT(id) number_teachers
FROM teachers;

\echo '     -- compter les livres ;'
SELECT COUNT(id) number_books
FROM books;

\echo '     -- compter les emprunts ;'
SELECT COUNT(id) number_loans
FROM loans;

\echo '     -- compter uniquement les étudiants actifs.'
SELECT COUNT(id) number_students_active
FROM students
WHERE is_active;


\echo ''
\echo '==========================='
\echo 'Exercice 2 - SUM()'
\echo '==========================='
\echo ''

\echo '     -- calculer la quantité totale de livres ;'
SELECT SUM(quantity) AS total_books
FROM books;

\echo '     -- calculer la somme des notes ;'
SELECT SUM(grade) AS sum_grades
FROM grades;

\echo '     -- calculer la somme des salaires.' -- pas de donnée (colonne absente)


\echo ''
\echo '==========================='
\echo 'Exercice 3 - AVG()'
\echo '==========================='
\echo ''

\echo '     -- calculer la moyenne des notes ;'
SELECT AVG(grade) average_grades
FROM grades;

\echo '     -- calculer la moyenne des salaires ;' -- indisponible

\echo '     -- calculer la moyenne des quantités disponibles.' 
SELECT AVG(quantity) AS average_quantities
FROM books;


\echo ''
\echo '==========================='
\echo 'Exercice 4 - MIN()'
\echo '==========================='
\echo ''

\echo '     -- trouver la plus petite note ;'
SELECT MIN(grade) AS lowest_grade
FROM grades;

\echo '     -- trouver le salaire minimum ;' --indisponible

\echo '     -- trouver la plus ancienne date d emprunt.'
SELECT MIN(borrowed_at) AS oldest_borrowed_date
FROM loans;



\echo ''
\echo '==========================='
\echo 'Exercice 5 - MAX()'
\echo '==========================='
\echo ''

\echo '     -- trouver la meilleure note ;'
SELECT MAX(grade) highest_grade
FROM grades;

\echo '     -- trouver le salaire le plus élevé ;' -- impossible

\echo '     -- trouver le livre possédant le plus d exemplaires.'
SELECT MAX(quantity) AS max_quantity
FROM books;


\echo ''
\echo '==================================='
\echo 'Exercice 6 - Plusieurs agrégats'
\echo '==================================='
\echo ''

\echo '     -- nombre de livres ;'
SELECT COUNT(*) AS number_books
FROM books;

\echo '     -- quantité totale ;'
SELECT SUM(quantity) AS total_quantity
FROM books;

\echo '     -- quantité moyenne ;'
SELECT AVG(quantity) AS average_quantity
FROM books;

\echo '     -- quantité minimale ;'
SELECT MIN(quantity) AS lowest_quantity
FROM books;

\echo '     -- quantité maximale.'
SELECT MAX(quantity) AS highest_quantity
FROM books;


\echo ''
\echo '========================================='
\echo 'Mini-projet - Library Statistics Dashboard'
\echo '========================================='
\echo ''


\echo ''
\echo '========== LIVRES =========='
SELECT
    COUNT(*) AS number_books,
    SUM(quantity) AS total_quantity,
    AVG(quantity) AS average_quantity,
    MIN(quantity) AS lowest_quantity,
    MAX(quantity) AS highest_quantity
FROM books;

\echo ''
\echo '========= EMPRUNTS ========='
SELECT 
    COUNT(*) AS number_loans,
    MIN(borrowed_at) AS first_loan,
    MAX(borrowed_at) AS last_loan
FROM loans;

\echo 'Nombre d auteurs'
SELECT COUNT(*) AS number_authors
FROM authors;

\echo 'Nombre d emprunteurs'
SELECT COUNT(*) AS number_borrowers
FROM borrowers;

\echo 'Livre le plus disponible'
SELECT title, quantity
FROM books
ORDER BY quantity DESC
LIMIT 1;

\echo 'Livre le moins disponible'
SELECT title, quantity
FROM books
ORDER BY quantity ASC
LIMIT 1;

\echo 'Nombre de livres actuellement empruntés.'
SELECT COUNT(*) AS books_currently_borrowed
FROM loans
WHERE returned_at IS NULL;

\echo 'Libres retournés'
SELECT COUNT(*) AS books_returned
FROM loans
WHERE returned_at IS NOT NULL;

\echo 'le nombre d exemplaires indisponibles.'
SELECT COUNT(*) AS unavailable_books
FROM books
WHERE quantity = 0;