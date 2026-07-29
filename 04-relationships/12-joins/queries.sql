
\echo ''
\echo '==========================================='
\echo 'Exercice 1 - INNER JOIN'
\echo '==========================================='
\echo ''

\echo '     -- afficher chaque livre avec son auteur ;'
SELECT 
    authors.firstname,
    authors.lastname,
    books.title
FROM books
INNER JOIN authors
ON books.author_id = authors.id;

\echo '     -- afficher chaque emprunt avec le nom de l emprunteur ;'
SELECT 
    loans.id AS loan_id,
    borrowers.firstname,
    borrowers.lastname
FROM loans
INNER JOIN borrowers
ON loans.borrower_id = borrowers.id;

\echo '     -- afficher chaque note avec le nom de l étudiant ;'
SELECT 
    students.firstname,
    students.lastname,
    grades.grade
FROM grades
INNER JOIN students
ON grades.student_id = students.id;

\echo '     -- afficher chaque note avec le titre du cours.'
SELECT 
    courses.title,
    grades.grade
FROM grades
INNER JOIN courses
ON grades.course_id = courses.id;


\echo ''
\echo '==========================================='
\echo 'Exercice 2 - INNER JOIN multiples'
\echo '==========================================='
\echo ''

\echo '     -- afficher le nom de l étudiant, le cours et la note ;'
SELECT 
    students.firstname,
    students.lastname,
    courses.title,
    grades.grade
FROM grades
INNER JOIN students
    ON grades.student_id = students.id
INNER JOIN courses
    ON grades.course_id = courses.id;

\echo '     -- afficher le livre, son auteur et son éditeur ;' 
-- Non réalisable avec les bases actuelles.
-- library_manager_db ne contient pas publishers.
-- relationships_db ne contient pas authors.
/*SELECT 
    authors.firstname,
    authors.lastname,
    books.title,
    publishers.name
FROM books
INNER JOIN authors
    ON books.author_id = authors.id
INNER JOIN publishers
    ON books.publisher_id = publishers.id;*/

\echo '     -- afficher l emprunteur, le livre emprunté et la date d emprunt.'
SELECT
    borrowers.firstname,
    borrowers.lastname,
    books.title,
    loans.borrowed_at
FROM loans
INNER JOIN borrowers
    ON loans.borrower_id = borrowers.id
INNER JOIN books
    ON loans.book_id = books.id
ORDER BY borrowers.firstname;


\echo ''
\echo '==========================================='
\echo 'Exercice 3 - LEFT JOIN'
\echo '==========================================='
\echo ''

\echo '     -- afficher tous les auteurs, même ceux n ayant aucun livre ;'
-- INSERTION d'un auteur
-- INSERT INTO authors (firstname, lastname, birth_date)
-- VALUES ('Victor', 'Hugo', '1802-02-26');

SELECT
    authors.firstname,
    authors.lastname,
    books.title
FROM authors
LEFT JOIN books
    ON authors.id = books.author_id;

\echo '     -- afficher tous les étudiants, même ceux n étant inscrits à aucun cours ;' 
/*SELECT 
    students.firstname,
    students.lastname,
    courses.title
FROM students
LEFT JOIN enrollments
    ON students.id = enrollments.student_id
LEFT JOIN courses
    ON courses.id = enrollments.course_id*/

\echo '     -- afficher tous les emprunteurs, même ceux n ayant jamais effectué d emprunt.' 
-- INSERT INTO borrowers (firstname, lastname, email, birth_date)
-- VALUES ('Jean', 'Dupont', 'jean.dupont@email.com', '1995-04-12');
SELECT 
    borrowers.firstname,
    borrowers.lastname,
    loans.id AS loans_id,
    books.title AS borrowed_book_title
FROM borrowers
LEFT JOIN loans
    ON borrowers.id = loans.borrower_id
LEFT JOIN books
    ON loans.book_id = books.id;


\echo ''
\echo '==========================================='
\echo 'Exercice 4 - RIGHT JOIN'
\echo '==========================================='
\echo ''

\echo '     -- afficher tous les livres et leurs auteurs ;'
SELECT 
    authors.firstname,
    authors.lastname,
    books.title
FROM authors
RIGHT JOIN books
    ON authors.id = books.author_id;

\echo '     -- afficher tous les cours et leurs étudiants.'
SELECT 
    students.firstname,
    students.lastname,
    courses.title
FROM students
RIGHT JOIN grades
    ON students.id = grades.student_id
RIGHT JOIN courses
    ON courses.id = grades.course_id;


\echo ''
\echo '================================='
\echo 'Exercice 5 - FULL OUTER JOIN'
\echo '================================='
\echo ''

\echo '     -- afficher tous les auteurs et tous les livres ;'
SELECT 
    authors.firstname,
    authors.lastname,
    books.title
FROM authors
FULL OUTER JOIN books
    ON authors.id = books.author_id;
    
\echo '     -- afficher tous les étudiants et tous les cours.'
SELECT 
    students.firstname,
    students.lastname,
    courses.title
FROM students
FULL OUTER JOIN grades
    ON students.id = grades.student_id
FULL OUTER JOIN courses
    ON courses.id = grades.course_id;

\echo '     -- Observer les lignes contenant des valeurs `NULL`.'


\echo ''
\echo '======================='
\echo 'Exercice 6 - Alias'
\echo '======================='
\echo ''

\echo '     -- Réécrire plusieurs requêtes précédentes en utilisant des alias (`a`, `b`, `s`, `c`, etc.) afin d améliorer leur lisibilité.'
\echo '     -- afficher tous les auteurs et tous les livres ;'
SELECT 
    a.firstname,
    a.lastname,
    b.title
FROM authors  a
FULL OUTER JOIN books b
    ON a.id = b.author_id;

\echo '     -- afficher tous les emprunteurs, même ceux n ayant jamais effectué d emprunt.'
SELECT 
    b.firstname,
    b.lastname,
    l.id AS loans_id,
    bk.title AS borrowed_book_title
FROM borrowers b
LEFT JOIN loans l
    ON b.id = l.borrower_id
LEFT JOIN books bk
    ON l.book_id = bk.id;
