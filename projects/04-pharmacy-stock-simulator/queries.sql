\echo 'Pharmacy Stock Simulator'
\echo ''

\echo '======== Lecture ========'
\echo ''

\echo '     -- tous les médicaments ;'
SELECT 
    *
FROM medicines;

\echo '     -- toutes les catégories ;'
SELECT 
    *
FROM categories;

\echo '     -- tous les fournisseurs.'
SELECT 
    *
FROM suppliers;


\echo '     - '
\echo '======== Filtrage ========'
\echo ''

\echo '     -- les médicaments dont le stock est inférieur à 10 ;'
SELECT 
    *
FROM medicines
WHERE stock < 10;

\echo '     -- les médicaments expirant avant une certaine date ;'
SELECT 
    *
FROM medicines
WHERE expiration_date < '2028-01-01';

\echo '     -- les médicaments d une catégorie donnée ;'
SELECT 
    *
FROM medicines
WHERE category_id = 3; 

\echo '     -- les médicaments d un fournisseur donné.'
SELECT *
FROM medicines
WHERE supplier_id = 2;


\echo '======== Agrégats ========'
\echo ''

\echo '     -- nombre de médicaments ;'
SELECT 
    COUNT(*) AS number_medicines
FROM medicines;

\echo '     -- stock total ;'
SELECT
    SUM(stock) AS total_stock
FROM medicines;

\echo '     -- prix moyen ;'
SELECT 
    ROUND(AVG(price), 2) AS average_price
FROM medicines;

\echo '     -- médicament le plus cher ;'
SELECT
    name,
    price
FROM medicines
ORDER BY price DESC
LIMIT 1;

\echo '     -- médicament le moins cher.'
SELECT
    name,
    price
FROM medicines
ORDER BY price ASC
LIMIT 1;


\echo '======== GROUP BY ========'
\echo ''

\echo '     -- nombre de médicaments par catégorie ;' 
SELECT 
    c.name AS medicine_category,
    COUNT(m.id) AS number_medicines
FROM medicines m
INNER JOIN categories c
    ON c.id = m.category_id
GROUP BY c.id, c.name;

\echo '     -- nombre de médicaments par fournisseur ;'
SELECT 
    s.name AS supplier_name,
    COUNT(m.id) AS number_medicines
FROM medicines m
INNER JOIN suppliers s
    ON s.id = m.supplier_id
GROUP BY s.id, s.name;

\echo '     -- valeur totale du stock par catégorie.'
SELECT 
    c.name AS medicine_category,
    SUM(m.stock) AS total_stock
FROM medicines m
INNER JOIN categories c
    ON c.id = m.category_id
GROUP BY c.id, c.name;

\echo '======== HAVING ========'
\echo ''

\echo '     -- catégories possédant au moins deux médicaments ;'
SELECT
    c.name AS category_name,
    COUNT(m.*) AS number_medicine
FROM medicines m
INNER JOIN categories c
    ON c.id = m.category_id
GROUP BY c.id, c.name
HAVING COUNT(m.*) >= 2; 

\echo '     -- fournisseurs possédant plus de trois médicaments.'
SELECT 
    s.name AS supplier_name,
    COUNT(m.*) AS number_medicines
FROM medicines m
INNER JOIN suppliers s
    ON s.id = m.supplier_id
GROUP BY s.id, s.name
HAVING COUNT(m.*) > 3;


\echo '======== JOIN ========'
\echo ''

\echo '     -- médicament + catégorie ;'
SELECT 
    m.name,
    m.dosage,
    c.name AS category
FROM medicines m
INNER JOIN categories c
    ON c.id = m.category_id;

\echo '     -- médicament + fournisseur ;'
SELECT 
    m.name,
    m.dosage,
    s.name AS supplier
FROM medicines m
INNER JOIN suppliers s
    ON s.id = m.supplier_id;

\echo '     -- médicament + catégorie + fournisseur.'
SELECT 
    m.name,
    m.dosage,
    c.name AS category,
    s.name AS supplier
FROM medicines m
INNER JOIN categories c
    ON c.id = m.category_id
INNER JOIN suppliers s
    ON s.id = m.supplier_id;

\echo '======== LEFT JOIN ========'
\echo ''

\echo '     -- toutes les catégories, même sans médicament ;'
SELECT 
    c.name,
    m.name AS medicine
FROM categories c 
LEFT JOIN medicines m
    ON c.id = m.category_id;

\echo '     -- tous les fournisseurs, même sans médicament.'
SELECT
    s.name,
    m.name AS medicine
FROM suppliers s 
LEFT JOIN medicines m
    ON s.id = m.supplier_id;


\echo '======== Dashboard ========'
\echo ''

SELECT 
    COUNT(m.*) AS number_medicines
FROM medicines m;

SELECT 
    COUNT(c.*) AS number_category
FROM categories c;

SELECT 
    COUNT(s.*) AS number_supplier
FROM suppliers s;

SELECT 
    SUM(stock) AS total_stock
FROM medicines;    

SELECT 
    ROUND(AVG(price), 2) AS average_price
FROM medicines;

SELECT
    name highest_medicine,
    price
FROM medicines
ORDER BY price DESC
LIMIT 1;

SELECT
    name lowest_medicine,
    price
FROM medicines
ORDER BY price ASC
LIMIT 1;

SELECT 
    c.name AS highest_medicine_category,
    COUNT(m.*) AS number_medicines
FROM medicines m
INNER JOIN categories c
    ON c.id = m.category_id
GROUP BY c.id, c.name
ORDER BY number_medicines DESC
LIMIT 1;

SELECT 
    s.name AS highest_supplier_name,
    COUNT(m.*) AS number_medicines
FROM medicines m
INNER JOIN suppliers s
    ON s.id = m.supplier_id
GROUP BY s.id, s.name
ORDER BY number_medicines DESC
LIMIT 1;