\echo ''
\echo '==========================================='
\echo 'Exercice 1 - Sous-requêtes dans WHERE'
\echo '==========================================='
\echo '' 

--Écrire les requêtes permettant de :

\echo '      -- afficher les médicaments plus chers que le prix moyen ;'
SELECT 
    name AS medicines,
    price,
    stock,
    expiration_date
FROM medicines
WHERE price > (
    SELECT 
        AVG(price)
    FROM medicines
);

\echo '      -- afficher les médicaments dont le stock est supérieur au stock moyen ;'
SELECT 
    name AS medicines,
    price,
    stock,
    expiration_date
FROM medicines
WHERE stock > (
    SELECT 
        AVG(stock)
    FROM medicines
);

\echo '      -- afficher les catégories possédant au moins un médicament coûtant plus de 15 € ;'
SELECT 
    name AS category
FROM categories 
WHERE categories.id IN (
    SELECT category_id
    FROM medicines
    WHERE price > 15
) ;

\echo '      -- afficher les fournisseurs proposant au moins un médicament expirant avant une date donnée.'
SELECT 
    name AS supplier
FROM suppliers
WHERE suppliers.id IN (
    SELECT supplier_id
    FROM medicines
    WHERE expiration_date < '2028-01-01'
);

\echo ''
\echo '==========================================='
\echo 'Exercice 2 - Sous-requêtes dans SELECT'
\echo '==========================================='
\echo ''

--Écrire les requêtes permettant de :

\echo '      -- afficher chaque médicament avec le prix moyen de tous les médicaments ;'
SELECT 
    name AS medicine,
    (SELECT ROUND(AVG(price), 2) AS average_price FROM medicines) AS average_price
FROM medicines;

\echo '      -- afficher chaque catégorie avec le nombre total de médicaments ;'
SELECT
    name AS category,
    (
        SELECT COUNT(*)
        FROM medicines
    ) AS total_medicines
FROM categories;

\echo '      -- afficher chaque fournisseur avec le nombre total de médicaments.'
SELECT 
    name AS supplier,
    (
        SELECT COUNT(id)
        FROM medicines
    ) AS total_medicines
FROM suppliers;


\echo ''
\echo '==========================================='
\echo 'Exercice 3 - Sous-requêtes dans FROM'
\echo '==========================================='
\echo '' 

\echo '      -- Créer une sous-requête calculant :'

\echo '      -- le stock total par catégorie.'
SELECT
    c.name AS category,
    sub.category_stock
FROM  (
    SELECT 
        category_id,
        SUM(stock) AS category_stock
    FROM medicines
    GROUP BY category_id
) AS sub
INNER JOIN categories c
    ON c.id = sub.category_id;


--Puis :

\echo '      -- afficher uniquement les catégories dont le stock dépasse 100 unités.'
SELECT
    c.name AS category,
    subtable.category_stock
FROM  (
    SELECT 
        category_id,
        SUM(stock) AS category_stock
    FROM medicines
    GROUP BY category_id
) AS subtable
INNER JOIN categories c
    ON c.id = subtable.category_id
WHERE category_stock > 100;

\echo ''
\echo '==========================================='
\echo 'Exercice 4 - Sous-requêtes corrélées'
\echo '==========================================='
\echo '' 


-- Écrire les requêtes permettant de :

\echo '      -- afficher les catégories contenant au moins un médicament ;'
SELECT 
    c.name AS category
FROM categories c
WHERE EXISTS(
    SELECT 1
    FROM medicines AS m
    WHERE m.category_id = c.id
);

\echo '      -- afficher les fournisseurs ayant au moins un médicament en stock ;'
SELECT 
    s.name AS supplier
FROM suppliers s
WHERE EXISTS(
    SELECT 1
    FROM medicines AS m
    WHERE m.supplier_id = s.id AND m.stock > 0
);

\echo '      -- afficher les médicaments dont le prix est supérieur à la moyenne de leur catégorie.'
SELECT 
    m.name AS medicine
FROM medicines m
WHERE m.price > (
    SELECT AVG(price)
    FROM medicines
    WHERE category_id = m.category_id
);

\echo ''
\echo '==========================================='
\echo 'Exercice 5 - Comparer JOIN et sous-requête'
\echo '==========================================='
\echo '' 

\echo '      -- Résoudre le même problème :'

\echo '      -- une fois avec un `JOIN`'
SELECT 
    m.name AS medicine,
    c.name AS category
FROM medicines AS m
INNER JOIN categories AS c
    ON m.category_id = c.id;

\echo '      -- une fois avec une sous-requête.'
SELECT 
    m.name AS medicine,
    (SELECT c.name
    FROM categories c
    WHERE c.id = m.category_id) AS category
FROM medicines m;

\echo '      -- Comparer les deux solutions.'
-- Même résultat mais je trouve JOIN plus simple.