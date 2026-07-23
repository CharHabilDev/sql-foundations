-- ===================
-- Exercice 2:
-- ===================

-- Tentative d'insertion d'un email déjà existant 
INSERT INTO users (username, email, created_at)
VALUES ('robert_code', 'bob.lefevre@email.com', '2026-07-23 14:15:00');

-- Tentative d'insertion d'un username déjà existant
INSERT INTO users (username, email, created_at)
VALUES ('alice_dev', 'nouvelle.alice@email.com', '2026-07-23 14:00:00');


-- ===================
-- Exercice 3:
-- ===================

-- Teste d'une insertion sans titre.
INSERT INTO books (title, author, publication_date)
VALUES (NULL, 'Albert Camus', '1942-06-15');


-- ===================
-- Exercice 5:
-- ===================

INSERT INTO products (price, stock) 
VALUES (45.00, 10);
-- Erreur : la colonne « name » est null

INSERT INTO products (name, price, stock) 
VALUES ('Clavier Mécanique', -15.00, 5);
-- Erreur : valeur négative de « price »

INSERT INTO products (name, price, stock) 
VALUES ('Tapis de souris', 12.00, -3);
-- Erreur : valeur négative de « stock »

INSERT INTO products (name, price, stock) 
VALUES ('Poste de Travail Ultra', 10000.00, 1);
-- Erreur : dépassement de capacité pour le type numeric(6,2)


-- ===================
-- Exercice 6:
-- ===================

-- Violation de la contrainte UNIQUE sur l'email
INSERT INTO employees (firstname, lastname, email, salary)
VALUES ('Jean-Marc', 'Durand', 'jean.dupont@entreprise.com', 3000.00);

-- Violation de la contrainte CHECK sur le salaire
INSERT INTO employees (firstname, lastname, email, salary)
VALUES ('Amandine', 'Rousseau', 'amandine.r@entreprise.com', -50.00);

-- violation : salaire == 0 
INSERT INTO employees(firstname, lastname, email, salary)
VALUES ('Julie', 'Martin', 'julie@entreprise.com', 0);

-- La colonne « lastname » contient des valeurs de type NULL
INSERT INTO employees (firstname, email, salary)
VALUES ('Thomas', 'thomas@entreprise.com', 2000.00);

-- Insertion de la valeur à la colonne « salary »
INSERT INTO employees (firtname, lastname, email, salary)
VALUES ('Marc', 'Garnier', 'marc.g@entreprise.com', 1500.00, NULL);


-- ===================
-- Exercice 8:
-- ===================

-- Clé étrangère absente dans la table « departement »
INSERT INTO employees (firtname, lastname, email, salary, department_id)
VALUES ('Sophie', 'Vidal', 'sophie.v@entreprise.com', 3100.00, 99);
