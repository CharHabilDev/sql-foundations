-- ===========================
-- Students
-- ===========================

INSERT INTO students(firstname, lastname, email, birth_date, enrolled_at, average_grade, is_active)
VALUES 
    ('Lucas', 'Bernard', 'lucas.bernard@email.com', '2004-03-15', '2025-09-01 09:00:00', 14.5, TRUE),
    ('Emma', 'Petit', 'emma.petit@email.com', '2005-07-22', '2025-09-01 09:15:00', 16.2, TRUE),
    ('Nathan', 'Thomas', 'nathan.thomas@email.com', '2003-11-05', '2024-09-02 10:00:00', 11.80, TRUE),
    ('Chloé', 'Durand', 'chloe.durand@email.com', '2004-01-30', '2025-09-01 10:30:00', 15.00, TRUE),
    ('Enzo', 'Richard', 'enzo.richard@email.com', '2002-05-14', '2023-09-04 11:00:00', 9.50, FALSE),
    ('Léa', 'Moreau', 'lea.moreau@email.com', '2005-09-18', '2025-09-01 11:15:00', 13.40, TRUE),
    ('Louis', 'Lefebvre', 'louis.lefebvre@email.com', '2004-12-01', '2025-09-02 14:00:00', 17.80, TRUE),
    ('Manon', 'Mercier', 'manon.mercier@email.com', '2003-04-25', '2024-09-02 14:30:00', 12.10, TRUE),
    ('Arthur', 'Rousseau', 'arthur.rousseau@email.com', '2004-08-09', '2025-09-01 15:00:00', 8.00, TRUE),
    ('Jade', 'Bonner', 'jade.bonner@email.com', '2001-10-12', '2023-09-04 15:45:00', NULL, FALSE);


-- ===========================
-- Teachers
-- ===========================

INSERT INTO teachers (firstname, lastname, email, birth_date, hired_at, subject, is_active)
VALUES 
    ('Thomas', 'Bernard', 'thomas.bernard@school.com', '1982-04-12', '2015-09-01', 'English', TRUE),
    ('Sophie', 'Leroy', 'sophie.leroy@school.com', '1988-11-23', '2019-02-15', 'History', TRUE),
    ('Alexandre', 'Martin', 'alexandre.martin@school.com', '1975-07-08', '2008-09-01', 'Physics', TRUE),
    ('Julie', 'Petit', 'julie.petit@school.com', '1991-03-30', '2022-09-01', 'Computer Science', TRUE),
    ('Marie', 'Dupont', 'marie.dupont@school.com', '1968-12-14', '2000-09-01', 'Mathematics', FALSE);


-- ===========================
-- Classrooms
-- ===========================

INSERT INTO classrooms(room_number, capacity)
VALUES 
    ('A101', 30),
    ('A102', 25),
    ('B201', 40),
    ('LAB01', 20),
    ('C305', 60)