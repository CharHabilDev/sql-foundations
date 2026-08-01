\echo ''
\echo '==========================================='
\echo 'Exercice 1 - SELF JOIN'
\echo '==========================================='
\echo ''

\echo '     -- afficher chaque employé avec son responsable ;'
SELECT 
    e.firstname AS employe,
    m.firstname AS manager
FROM employees AS e
INNER JOIN employees AS m 
    ON e.manager_id = m.id;

\echo '     -- afficher les employés n ayant aucun responsable ;'
SELECT firstname
FROM employees 
WHERE manager_id IS NULL;

\echo '     -- afficher les responsables sans utiliser leur identifiant.'
SELECT DISTINCT
    m.firstname AS manager
FROM employees AS e
INNER JOIN employees AS m 
    ON e.manager_id = m.id;


\echo ''
\echo '==========================================='
\echo 'Exercice 2 - JOINTURES MULTIPLES'
\echo '==========================================='
\echo ''

-- Dans **student_manager_db**, écrire les requêtes permettant de :

\echo '     -- afficher le nom complet de l étudiant, le cours et la note ;'
SELECT 
    s.firstname,
    c.title AS course,
    g.grade
FROM grades AS g
INNER JOIN students AS s
    ON s.id = g.student_id
INNER JOIN courses AS c
    ON c.id = g.course_id
ORDER BY grade DESC;

\echo '     -- afficher le nombre de cours suivis par étudiant ;'
SELECT 
    s.firstname,
    COUNT(c.title) AS course_number
FROM students AS s
INNER JOIN grades AS g
    ON s.id = g.student_id
INNER JOIN courses AS c
    ON c.id = g.course_id
GROUP BY firstname;

\echo '     -- afficher la moyenne de chaque étudiant ;'
SELECT 
    s.firstname,
    AVG(g.grade) AS student_average
FROM students s
INNER JOIN grades g
    ON s.id = g.student_id
GROUP BY firstname
ORDER BY student_average DESC;

\echo '     -- afficher les étudiants ayant une moyenne supérieure à 15.'
SELECT 
    s.firstname,
    AVG(g.grade) AS student_average
FROM students s
INNER JOIN grades g
    ON s.id = g.student_id
GROUP BY firstname
HAVING AVG(g.grade) > 15 
ORDER BY student_average DESC;


\echo ''
\echo '==========================================='
\echo 'Exercice 3 - JOINTURES MULTIPLES'
\echo '==========================================='
\echo ''

-- Dans **library_manager_db**, écrire les requêtes permettant de :

\echo '     -- afficher le livre, son auteur et l emprunteur ;'
SELECT 
    b.title,
    CONCAT (a.firstname, ' ', a.lastname) AS author_name,
    CONCAT (br.firstname, ' ', br.lastname) AS borrower_name
FROM loans l
INNER JOIN books b
    ON l.book_id = b.id
INNER JOIN authors a
    ON a.id = b.author_id
INNER JOIN borrowers br
    ON br.id = l.borrower_id;

\echo '     -- afficher tous les livres jamais empruntés ;'
-- INSERTION de données
--INSERT INTO authors(firstname, lastname, birth_date)
--VALUES ('Albert', 'Camus', '1913-11-07');
--INSERT INTO books(title, isbn, publication_date, author_id, quantity)
--VALUES ('L Étranger', '978-2070360024', '1942-06-15', 6, 7);
SELECT
    b.*
FROM books b
LEFT JOIN loans l
    ON b.id = l.book_id
WHERE l.id IS NULL;

\echo '     -- afficher le nombre d emprunts par livre ;'
SELECT 
    b.title AS book,
    COUNT(book_id) number_loans
FROM loans l
INNER JOIN books b
    ON l.book_id = b.id
GROUP BY book
ORDER BY number_loans DESC;

\echo '     -- afficher le nombre d emprunts par auteur ;' -- 

SELECT
    --b.title,
    a.firstname,
    COUNT(l.book_id) loans_number
FROM loans l
INNER JOIN books b
    ON b.id = l.book_id
INNER JOIN authors a
    ON a.id = b.author_id
GROUP BY a.firstname
ORDER BY loans_number DESC;

\echo '     -- afficher les auteurs dont les livres ont été empruntés au moins deux fois.'
SELECT
    a.firstname,
    COUNT(l.book_id) AS loans_number
FROM loans l
INNER JOIN books b
    ON b.id = l.book_id
INNER JOIN authors a
    ON a.id = b.author_id
GROUP BY a.firstname
HAVING COUNT(l.book_id) >= 2
ORDER BY loans_number DESC;


\echo ''
\echo '==========================================='
\echo 'Exercice 4 - PLUSIEURS JOIN + GROUP BY'
\echo '==========================================='
\echo ''

-- Écrire les requêtes permettant de :

\echo '     -- compter le nombre d étudiants par cours ;' 
SELECT 
    c.title AS course,
    COUNT (g.student_id) AS student_number
FROM grades g
INNER JOIN courses c 
    ON g.course_id = c.id
GROUP BY c.title;

\echo '     -- calculer la moyenne des notes par cours ;'
SELECT
    c.title AS course,
    AVG(g.grade) AS average
FROM grades g
INNER JOIN courses c
    ON g.course_id = c.id
GROUP BY c.title;

\echo '     -- compter le nombre de livres par auteur ;'
SELECT 
    a.firstname || ' ' || a.lastname AS author,
    COUNT(*) AS book_number
    --b.title AS book_number
FROM books b
INNER JOIN authors a
    ON a.id = b.author_id
GROUP BY author
ORDER BY book_number DESC;

\echo '     -- calculer le nombre total d emprunts par emprunteur.'
SELECT 
    br.firstname,
    COUNT(l.borrower_id) AS loan_number
FROM loans l
INNER JOIN borrowers br
    ON br.id = l.borrower_id
GROUP BY
    br.id,
    br.firstname,
    br.lastname;