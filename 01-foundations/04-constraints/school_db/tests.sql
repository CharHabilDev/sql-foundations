INSERT INTO students (firstname, lastname, email, birth_date, average_grade)
VALUES ('Jean', 'Dupont', 'jean.d@email.com', '2005-04-12', 20.50);
    --- Résultat attendu :
    -- Rejet de l'insertion. Violation de la contrainte ck_students_average_grade


/* Doublon d'adresse email */
-- Ligne valide 
INSERT INTO students (firstname, lastname, email, birth_date)
VALUES ('Alice', 'Martin', 'doublon@email.com', '2004-08-19');

-- Ligne invalide 
INSERT INTO students (firstname, lastname, email, birth_date)
VALUES ('Bob', 'Lefebvre', 'doublon@email.com', '2005-11-02');
    -- Résultat attendu :
    -- Rejet de l'insertion. Violation de la contrainte d'unicité sur la colonne email


INSERT INTO students (firstname, lastname, email)
VALUES ('Luc', 'Lucas', 'luc@email.com');
    -- Résultat attendu :
    -- Rejet de l'insertion. La colonne birth_date ne peut pas contenir de valeur NULL


/* Table teachers*/

-- Insertion sans mentionner la colonne hired_at
INSERT INTO teachers (firstname, lastname, email, birth_date, subject)
VALUES ('Marc', 'Dumont', 'marc.dumont@school.com', '1985-06-15', 'Informatique');

-- Vérification  du résultat
SELECT firstname, lastname, hired_at 
FROM teachers 
WHERE email = 'marc.dumont@school.com';


INSERT INTO teachers (firstname, lastname, email, birth_date)
VALUES ('Sophie', 'Roux', 'sophie@school.com', '1990-12-25');
    -- Résultat attendu :
    -- Rejet de l'insertion. La colonne subject ne peut pas contenir de valeur NULL


/* Table classrooms */

INSERT INTO classrooms (room_number, capacity)
VALUES ('B101', -5);
    -- Résultat attendu :
    -- Rejet de l'insertion. 

/* Numéro de salle dupliqué */

-- Ligne valide
INSERT INTO classrooms (room_number, capacity)
VALUES ('Amphi A', 150);

-- Ligne invalide
INSERT INTO classrooms (room_number, capacity)
VALUES ('Amphi A', 200);
    -- Résultat attendu :
    -- Rejet de l'insertion. Le numéro de salle Amphi A existe déjà
