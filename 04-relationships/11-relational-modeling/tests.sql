-- ===========================
-- Exercice 5 - Tests
-- ===========================

-- ===========================
-- Insertion valide
-- ===========================

INSERT INTO persons (firstname, lastname, email, birthdate, gender)
VALUES ('Alice', 'Martin', 'alice@email.com', '1998-04-12', 'F');

INSERT INTO passports (
    passport_number,
    person_id,
    issue_date,
    expired_at,
    issuing_country
)
VALUES (
    'FR1234567',
    1,
    '2025-01-01',
    '2035-01-01',
    'France'
);

-- ===========================
-- Clé étrangère inexistante
-- ===========================

INSERT INTO passports (
    passport_number,
    person_id,
    issue_date,
    expired_at,
    issuing_country
)
VALUES (
    'FR9999999',
    99,
    '2025-01-01',
    '2035-01-01',
    'France'
);

-- Attendu :
-- ERROR: insert or update on table "passports"
-- violates foreign key constraint "fk_passports_person"

-- ===========================
-- Violation One-to-One
-- ===========================

INSERT INTO passports (
    passport_number,
    person_id,
    issue_date,
    expired_at,
    issuing_country
)
VALUES (
    'FR8888888',
    1,
    '2026-01-01',
    '2036-01-01',
    'France'
);

-- Attendu :
-- ERROR: duplicate key value violates unique constraint
-- "uq_passports_person_id"


-- Création d'un étudiant
INSERT INTO students (
    matricule,
    firstname,
    lastname,
    email,
    birthdate
)
VALUES (
    'STU001',
    'Jean',
    'Dupont',
    'jean@email.com',
    '2004-05-15'
);

-- Création d'un cours
INSERT INTO courses (title)
VALUES ('SQL');

-- Inscription valide
INSERT INTO enrollments (
    student_id,
    course_id
)
VALUES (1, 1);

-- Même étudiant, même cours
INSERT INTO enrollments (
    student_id,
    course_id
)
VALUES (1, 1);

-- Attendu :
-- ERROR: duplicate key value violates unique constraint
-- "uq_student_course"