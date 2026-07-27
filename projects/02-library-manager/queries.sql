\echo 'LIBRARY MANAGER'
\echo ''

\echo '     -- Afficher tous les auteurs'
SELECT *
FROM authors;

\echo '     -- Afficher tous les livres'
SELECT *
FROM books;

\echo '     -- Afficher les livres disponibles'
SELECT id, title
FROM books
WHERE quantity > 0;

\echo '     -- Afficher les livres contenant "Code"'
SELECT id, title
FROM books
WHERE title LIKE ('%Code%');

\echo '     -- Afficher les livres contenant "python", "Python", "PYTHON"'
SELECT id, title
FROM books
WHERE title ILIKE ('%python%');

\echo '     -- Afficher les livres publiés entre deux dates'
SELECT id, title
FROM books
WHERE publication_date BETWEEN '2017-01-01' and '2019-12-31';

\echo '     -- Afficher certains auteurs'
SELECT id, CONCAT(firstname, ' ', lastname) AS full_name
FROM authors
WHERE firstname IN (
    'Robert',
    'Andrew',
    'David'
);

\echo '     -- Afficher l ID des livres rendus'
SELECT id, borrower_id, book_id
FROM loans
WHERE returned_at IS NOT NULL;

\echo '     -- Afficher l ID des livres non rendus'
SELECT id, borrower_id, book_id
FROM loans
WHERE returned_at IS NULL;

\echo '     -- Afficher les titres en majuscules'
SELECT id, UPPER(title) AS title_upper
FROM books;

\echo '     -- Afficher les 3 titres les plus longs'
SELECT id, title
FROM books
ORDER BY LENGTH(title) DESC
LIMIT 3;

\echo '     -- Afficher les trois premières lettres des titres'
SELECT id, SUBSTRING(title FROM 1 FOR 3)
FROM books;

\echo '     -- Afficher les ID des authors ayant des livres'
SELECT DISTINCT author_id
FROM books;

\echo '     -- Inventaire'
SELECT CONCAT(title, ' (', quantity, ' exemplaires)')
    AS inventory
FROM books
ORDER BY title ASC;

