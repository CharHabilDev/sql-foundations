\echo '======================================'
\echo '     INSERTION TABLE students'
\echo '======================================'

INSERT INTO students (
    matricule,
    firstname,
    lastname,
    email,
    birthdate,
    is_active
)
VALUES
('STU001', 'Alice', 'Martin', 'alice.martin@example.com', '2004-05-12', TRUE),
('STU002', 'Bob', 'Durand', 'bob.durand@example.com', '2003-11-21', TRUE),
('STU003', 'Chloé', 'Bernard', 'chloe.bernard@example.com', '2005-02-18', FALSE),
('STU004', 'David', 'Petit', 'david.petit@example.com', '2004-07-09', TRUE),
('STU005', 'Emma', 'Robert', 'emma.robert@example.com', '2003-03-27', TRUE),
('STU006', 'Farid', 'Diallo', 'farid.diallo@example.com', '2004-09-14', FALSE),
('STU007', 'Grace', 'Mensah', 'grace.mensah@example.com', '2005-06-03', TRUE),
('STU008', 'Hugo', 'Leroy', 'hugo.leroy@example.com', '2003-12-30', TRUE),
('STU009', 'Inès', 'Moreau', 'ines.moreau@example.com', '2004-04-16', TRUE),
('STU010', 'Jean', 'Dupont', 'jean.dupont@example.com', '2005-08-22', FALSE);


\echo ''
\echo '======================================'
\echo '     INSERTION TABLE teachers'
\echo '======================================'
INSERT INTO teachers (
    firstname,
    lastname,
    email,
    is_active
)
VALUES
('Marie', 'Dubois', 'marie.dubois@example.com', TRUE),
('Thomas', 'Lefevre', 'thomas.lefevre@example.com', TRUE),
('Sarah', 'Nguyen', 'sarah.nguyen@example.com', TRUE),
('Lucas', 'Johnson', 'lucas.johnson@example.com', FALSE);


\echo ''
\echo '======================================'
\echo '     INSERTION TABLE courses'
\echo '======================================'

INSERT INTO courses (
    title,
    teacher_id
)
VALUES
('Mathematics', 1),
('Physics', 2),
('Chemistry', 3),
('Computer Science', 1),
('History', 4),
('English', 2);


\echo ''
\echo '======================================'
\echo '     INSERTION TABLE grades'
\echo '======================================'

INSERT INTO grades (
    student_id,
    course_id,
    grade
)
VALUES
(1, 1, 16.50),
(1, 2, 14.00),

(2, 1, 18.25),
(2, 4, 17.00),

(3, 3, 12.50),
(3, 5, 10.75),

(4, 2, 8.50),
(4, 6, 13.00),

(5, 1, 19.50),
(5, 3, 17.80),

(6, 4, 9.00),
(6, 2, 11.50),

(7, 6, 15.25),
(7, 5, 16.00),

(8, 3, 7.50),
(8, 1, 12.00),

(9, 2, 18.75),
(9, 4, 17.25),

(10, 5, 10.00),
(10, 6, 14.50);