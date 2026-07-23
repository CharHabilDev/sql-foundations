-- ===================
-- Exercice 2:
-- ===================

INSERT INTO users (username, email, created_at)
VALUES 
    ('alice_dev', 'alice.durand@email.com', '2026-07-23 10:15:00'),
    ('bob_coder', 'bob.lefevre@email.com', '2026-07-23 11:30:00'),
    ('charlie_ux', 'charlie.martin@email.com', '2026-07-23 12:45:00');


-- =================
-- Exercice 3:
-- =================

INSERT INTO books (title, author, publication_date)
VALUES 
    ('Le Petit Prince', 'Antoine de Saint-Exupéry', '1943-04-06'),
    ('1984', 'George Orwell', '1949-06-08'),
    ('Les Misérables', 'Victor Hugo', '1862-04-03'),
    ('Le Seigneur des Anneaux', 'J.R.R. Tolkien', '1954-07-29');


-- =================
-- Exercice 4:
-- =================

INSERT INTO tasks (title, completed, created_at)
VALUES 
    ('Créer le dépôt GitHub', TRUE, '2026-07-20 09:00:00'),
    ('Valider les maquettes Figma', TRUE, '2026-07-22 14:30:00'),
    ('Planifier les entretiens', FALSE, '2026-07-23 10:00:00');

-- Insertion en se basant sur les valeurs par défaut de commpleted et created_at
INSERT INTO tasks (title)
VALUES 
    ('Rédiger le rapport mensuel'),
    ('Mettre à jour la documentation API');


-- =================
-- Exercice 5:
-- =================

-- Test 1 : Insertion standard complète
INSERT INTO products (name, price, stock) 
VALUES ('Ordinateur Portable', 899.99, 15);

-- Test 2 : Utilisation du stock par défaut (0)
INSERT INTO products (name, price) 
VALUES ('Souris Sans Fil', 25.50);

-- Test 3 : Prix limite bas
INSERT INTO products (name, price, stock) 
VALUES ('Câble HDMI 1m', 0.01, 0);

-- Test 4 : Prix maximum autorisé par NUMERIC(6,2)
INSERT INTO products (name, price, stock) 
VALUES ('Serveur Entreprise', 9999.99, 2);


-- =================
-- Exercice 6:
-- =================

INSERT INTO employees (firstname, lastname, email, salary, is_active)
VALUES 
    ('Jean', 'Dupont', 'jean.dupont@entreprise.com', 2500.00, TRUE),
    ('Marie', 'Curie', 'marie.curie@entreprise.com', 3800.50, TRUE),
    ('Luc', 'Martin', 'luc.martin@entreprise.com', 1950.00, FALSE);

INSERT INTO employees (firstname, lastname, email, salary)
VALUES ('Paul', 'Lefebvre', 'paul.lefebvre@entreprise.com', 2200.00); 


-- =================
-- Exercice 8:
-- =================

INSERT INTO departments (name, location)
VALUES 
    ('Ressources Humaines', 'Bâtiment A'),
    ('Informatique', 'Bâtiment B'),
    ('Marketing', 'Bâtiment C');

-- Association d'un employer à un département (En executant seed.sql, 
-- est qu'il y aura d'erreur comme en haut il n'y a pas de département dans les autres insertions.)
INSERT INTO employees (firstname, lastname, email, salary, department_id)
VALUES ('Thomas', 'Durand', 'thomas.d@entreprise.com', 2800.00, 2);
