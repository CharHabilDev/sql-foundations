\echo ''
\echo '==========================================='
\echo 'Exercice 1 - CREATE VIEW'
\echo '==========================================='
\echo '' 

-- Créer les vues suivantes :

\echo '- medicines_with_categories'
CREATE VIEW medicines_with_categories AS
SELECT 
    m.name AS medicine,
    c.name AS category,
    m.price,
    m.stock
FROM medicines m
INNER JOIN categories c
    ON c.id = m.category_id;

\echo '- medicines_with_suppliers'
CREATE VIEW medicines_with_suppliers AS
SELECT 
    m.name AS medicine,
    s.name AS supplier,
    m.price,
    m.stock
FROM medicines m
INNER JOIN suppliers s
    ON s.id = m.supplier_id;

\echo '- medicines_complete'
CREATE VIEW medicines_complete AS
SELECT 
    m.name AS medicine,
    c.name AS category,
    s.name AS supplier,
    m.dosage,
    m.price,
    m.stock
FROM medicines m
INNER JOIN categories c
    ON c.id = m.category_id
INNER JOIN suppliers s
    ON s.id = m.supplier_id;
    

\echo ''
\echo '==========================================='
\echo 'Exercice 2 - CREATE OR REPLACE VIEW'
\echo '==========================================='
\echo '' 

\echo 'Modifier la vue `medicines_complete` afin dajouter :'

\echo '- m.id'
\echo '- expiration_date'
CREATE OR REPLACE VIEW medicines_complete AS 
SELECT 
    m.id AS medicine_id,
    m.name AS medicine,
    c.name AS category,
    s.name AS supplier,
    m.dosage,
    m.price,
    m.stock,
    m.expiration_date
FROM medicines m
INNER JOIN categories c
    ON c.id = m.category_id
INNER JOIN suppliers s
    ON s.id = m.supplier_id;


\echo ''
\echo '==========================================='
\echo 'Exercice 4 - Vues avec agrégats'
\echo '==========================================='
\echo '' 

-- Créer une vue affichant :

\echo '- catégorie ;'
\echo '- nombre de médicaments ;'
\echo '- stock total ;'
\echo '- prix moyen.'

CREATE VIEW medicines_details AS
SELECT 
    c.name AS category,
    COUNT(m.id) AS number_medicines,
    SUM(m.stock) AS total_stock,
    ROUND(AVG(m.price), 2) AS average_price
FROM medicines m
INNER JOIN categories c
    ON m.category_id = c.id
GROUP BY 
    c.id,
    c.name;


\echo ''
\echo '==========================================='
\echo 'Exercice 5 - Mise à jour des vues'
\echo '==========================================='
\echo '' 

\echo 'Créer une vue simple basée uniquement sur la table `categories`.'
CREATE VIEW categories_view AS
SELECT 
    *
FROM categories;