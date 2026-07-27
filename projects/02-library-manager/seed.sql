\echo ''
\echo '======================================'
\echo '     INSERTION TABLE authors'
\echo '======================================'
INSERT INTO authors (firstname, lastname, birth_date)
VALUES
    ('Robert', 'Martin', '1952-12-05'),
    ('Martin', 'Fowler', '1963-12-18'),
    ('Eric', 'Matthes', '1980-06-15'),
    ('Luciano', 'Ramalho', '1970-09-22'),
    ('Andrew', 'Hunt', '1964-01-01'),
    ('David', 'Thomas', '1956-10-10');


\echo ''
\echo '======================================'
\echo '     INSERTION TABLE books'
\echo '======================================'
INSERT INTO books (
    title,
    isbn,
    publication_date,
    quantity,
    author_id
)
VALUES
    ('Clean Code', '978-0-13-235088-4', '2008-08-11', 5, 1),
    ('Clean Architecture', '978-0-13-449416-6', '2017-09-20', 3, 1),
    ('Refactoring', '978-0-13-475759-9', '2018-11-19', 4, 2),
    ('Python Crash Course', '978-1-59327-928-8', '2019-05-03', 8, 3),
    ('Fluent Python', '978-1-49205-635-5', '2022-03-31', 2, 4),
    ('The Pragmatic Programmer', '978-0-13-595705-9', '2019-09-13', 6, 5);


\echo ''
\echo '======================================'
\echo '     INSERTION TABLE borrowers'
\echo '======================================'
INSERT INTO borrowers (
    firstname,
    lastname,
    email,
    birth_date
)
VALUES
    ('Alice', 'Martin', 'alice.martin@email.com', '2002-05-14'),
    ('Bob', 'Durand', 'bob.durand@email.com', '2001-11-08'),
    ('Chloé', 'Bernard', 'chloe.bernard@email.com', '2003-01-25'),
    ('David', 'Petit', 'david.petit@email.com', '2000-07-18'),
    ('Emma', 'Moreau', 'emma.moreau@email.com', '2004-09-10'),
    ('Farid', 'Diallo', 'farid.diallo@email.com', '2002-02-28'),
    ('Grace', 'Mensah', 'grace.mensah@email.com', '2003-12-03'),
    ('Hugo', 'Leroy', 'hugo.leroy@email.com', '2001-04-09');




\echo ''
\echo '======================================'
\echo '     INSERTION TABLE loans'
\echo '======================================'
INSERT INTO loans (
    borrower_id,
    book_id,
    borrowed_at,
    expected_return_date,
    returned_at
)
VALUES
    (1, 1, '2026-07-01 10:15:00', '2026-07-16', '2026-07-14'),
    (2, 4, '2026-07-05 14:20:00', '2026-07-20', NULL),
    (3, 2, '2026-07-08 09:10:00', '2026-07-23', '2026-07-22'),
    (4, 6, '2026-07-10 16:40:00', '2026-07-25', NULL),
    (5, 3, '2026-07-12 11:30:00', '2026-07-27', NULL),
    (6, 5, '2026-07-14 15:00:00', '2026-07-29', '2026-07-27'),
    (7, 1, '2026-07-18 13:50:00', '2026-08-02', NULL),
    (8, 4, '2026-07-20 08:45:00', '2026-08-04', NULL),
    (1, 6, '2026-07-21 10:00:00', '2026-08-05', NULL),
    (3, 3, '2026-07-22 09:30:00', '2026-08-06', NULL);