\echo ''
\echo '==========================================='
\echo 'Exercice 1 - WITH'
\echo '==========================================='
\echo '' 

-- Écrire les requêtes permettant de :

\echo '       -- créer une CTE contenant les médicaments dont le prix dépasse 15 € ;'
WITH expensive_medicines AS
(
    SELECT 
        name AS medicine,
        price 
    FROM medicines
    WHERE price > 15 
)

SELECT *
FROM expensive_medicines;

\echo '       -- créer une CTE contenant les médicaments ayant un stock inférieur à 20 ;'
WITH lowest_stock_medicines AS 
(
    SELECT 
        name AS medicine,
        stock
    FROM medicines
    WHERE stock < 20
)

SELECT *
FROM lowest_stock_medicines;


\echo ''
\echo '==========================================='
\echo 'Exercice 2 - WITH + GROUP BY'
\echo '==========================================='
\echo '' 

\echo '     -- Créer une CTE calculant :'

\echo '       -- le nombre de médicaments par catégorie ;'
\echo '       -- le stock total par catégorie ;'
\echo '       -- le prix moyen par catégorie.'

\echo '     -- Puis afficher les résultats.'
WITH number_medicine_by_category AS
(
    SELECT 
        category_id,
        COUNT(id) AS number_category
    FROM medicines
    GROUP BY category_id
),

stock_by_category AS
(
    SELECT 
        category_id,
        SUM(stock) AS stock
    FROM medicines
    GROUP BY category_id
)

SELECT 
    --n.category_id,
    c.name,
    n.number_category,
    s.stock
FROM categories c
INNER JOIN number_medicine_by_category AS n
    ON c.id = n.category_id
INNER JOIN stock_by_category AS s
    ON c.id = s.category_id;
/*FROM number_medicine_by_category n
INNER JOIN stock_by_category AS s
    ON N.category_id = s.category_id*/


\echo ''
\echo '==========================================='
\echo 'Exercice 3 - Plusieurs CTE'
\echo '==========================================='
\echo '' 

\echo '     -- Créer deux CTE :'

\echo '       -- `stock_summary`'
\echo '       -- `price_summary`'

\echo '     -- Puis les réunir dans une requête finale affichant :'

\echo '       -- catégorie ;'
\echo '       -- stock total ;'
\echo '       -- prix moyen.'

WITH stock_summary AS
(
    SELECT 
        category_id,
        SUM(stock) AS total_stock
    FROM medicines
    GROUP BY category_id
),

price_summary AS
(
    SELECT 
        category_id,
        ROUND(AVG(price), 2) AS average_price
    FROM medicines
    GROUP BY category_id
)

SELECT
    c.name,
    p.average_price,
    s.total_stock
FROM categories c
INNER JOIN stock_summary AS s
    ON c.id = s.category_id
INNER JOIN price_summary AS p
    ON c.id = p.category_id;


\echo ''
\echo '==========================================='
\echo 'Exercice 4 - Remplacer une sous-requête'
\echo '==========================================='
\echo '' 

\echo '     -- Réécrire une requête du chapitre précédent utilisant une sous-requête en utilisant une CTE.'
/*SELECT
    m.name AS medicine,
    (SELECT c.name
    FROM categories c
    WHERE c.id = m.category_id) AS category
FROM medicines m;*/

WITH category_medicine AS
(
    SELECT
        id AS category_id,
        name AS category
    FROM categories
)

SELECT
    m.name AS medicine,
    c.category
FROM medicines m
INNER JOIN category_medicine c
    ON m.category_id = c.category_id;


\echo ''
\echo '==========================================='
\echo 'Exercice 5 - CTE récursif'
\echo '==========================================='
\echo '' 

\echo '     -- Créer une CTE récursive affichant :'
/*
1
2
3
...
10

Observer le fonctionnement.
*/

WITH RECURSIVE numbers AS
(
    SELECT 1 AS n
    
    UNION ALL

    SELECT n + 1
    FROM numbers
    WHERE n < 10
) 

SELECT *
FROM numbers