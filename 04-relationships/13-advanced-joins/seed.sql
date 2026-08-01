INSERT INTO employees (
    firstname,
    lastname,
    position,
    manager_id
)
VALUES
-- Directeur général
('Alice', 'Martin', 'CEO', NULL),

-- Managers
('David', 'Dupont', 'IT Manager', 1),
('Sophie', 'Bernard', 'HR Manager', 1),
('Thomas', 'Robert', 'Sales Manager', 1),

-- Développeurs
('Lucas', 'Moreau', 'Backend Developer', 2),
('Emma', 'Petit', 'Frontend Developer', 2),
('Nathan', 'Garcia', 'Database Administrator', 2),

-- Ressources humaines
('Chloé', 'Roux', 'HR Assistant', 3),

-- Équipe commerciale
('Julien', 'Simon', 'Sales Representative', 4),
('Camille', 'Laurent', 'Sales Representative', 4),

-- Employés sans équipe
('Noah', 'Lefevre', 'Accountant', 1),
('Lina', 'Michel', 'Receptionist', 1);