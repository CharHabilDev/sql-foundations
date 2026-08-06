--SELECT * FROM categories;
--SELECT * FROM customers;
--SELECT * FROM order_items;
--SELECT * FROM orders;
--SELECT * FROM products;

\echo '====== Lecture ======'

\echo '     -- tous les produits'
SELECT 
    *
FROM products;

\echo '     -- tous les clients'
SELECT 
    *
FROM customers;

\echo '     -- toutes les commandes'
SELECT 
    *
FROM orders;

\echo '     -- commandes terminées'
SELECT 
    *
FROM orders
WHERE status ILIKE '%Completed%';

\echo '     -- commandes annulées'
SELECT 
    *
FROM orders
WHERE status ILIKE '%Cancelled%';


\echo '====== Agrégats ======'

\echo '     -- nombre de commandes'
SELECT
    COUNT(id) AS order_number
FROM orders;

\echo '     -- nombre de clients'
SELECT
    COUNT(id) AS customer_number
FROM customers;

\echo '     -- nombre de produits'
SELECT 
    COUNT(id) AS product_number
FROM products;
\echo '     -- chiffre d affaires total'
SELECT 
    SUM(quantity * unit_price) AS total_revenue
FROM order_items;

\echo '     -- panier moyen'
SELECT
    ROUND(AVG(quantity * unit_price), 2) middle_average
FROM order_items;


\echo '====== GROUP BY ======'

\echo '     -- ventes par catégorie'
SELECT 
    c.name AS category,
    SUM(quantity * unit_price) total_sell
FROM order_items AS oi
INNER JOIN products AS p
    ON p.id = oi.product_id
INNER JOIN categories AS c
    ON c.id = p.category_id
GROUP BY 
    c.id,
    c.name;

\echo '     -- ventes par produit'
SELECT 
    p.name AS product,
    SUM(quantity * unit_price) total_sell
FROM order_items AS oi
INNER JOIN products p
    ON p.id = oi.product_id
GROUP BY 
    p.id,
    p.name;

\echo '     -- commandes par client'
SELECT
    c.id AS customer_id,
    CONCAT(c.firstname, ' ', c.lastname) AS customer,
    COUNT(DISTINCT o.id) AS number_orders
FROM customers c
INNER JOIN orders o
    ON c.id = o.customer_id
GROUP BY
    c.id,
    c.firstname,
    c.lastname
ORDER BY number_orders DESC;

\echo '     -- chiffre d affaires par ville'
SELECT 
    c.city ,
    SUM(oi.quantity * oi.unit_price) AS total_
FROM order_items oi
INNER JOIN orders o
    ON o.id = oi.order_id
INNER JOIN customers c
    ON c.id = o.customer_id
GROUP BY 
    c.city;


\echo '====== HAVING ======'

\echo '     -- catégories ayant vendu plus de 10 produits'
SELECT
    c.name AS category,
    SUM(oi.quantity) AS total_products_sold
FROM order_items oi
INNER JOIN products p
    ON p.id = oi.product_id
INNER JOIN categories c
    ON c.id = p.category_id
GROUP BY
    c.id,
    c.name
HAVING SUM(oi.quantity) > 10
ORDER BY total_products_sold DESC;

\echo '     -- clients ayant passé au moins 3 commandes'
SELECT
    CONCAT(c.firstname, ' ', c.lastname) AS customer,
    COUNT(DISTINCT o.id) AS number_orders
FROM customers c
INNER JOIN orders o
    ON c.id = o.customer_id
GROUP BY
    c.id,
    c.firstname,
    c.lastname
HAVING COUNT(DISTINCT o.id) >= 3
ORDER BY number_orders DESC;


\echo '====== JOIN ======'

\echo '     -- commande + client'
SELECT
    CONCAT(c.firstname, ' ', c.lastname) AS customer,
    c.city,
    o.ordered_at,
    o.status
FROM orders AS o
INNER JOIN customers AS c
    ON c.id = o.customer_id;

\echo '     -- commande + produits'
SELECT
    p.name AS product,
    p.stock,
    p.price,
    o.ordered_at,
    o.status
FROM order_items AS oi
INNER JOIN products AS p
    ON p.id = oi.product_id
INNER JOIN orders AS o
    ON o.id = oi.order_id;

\echo '     -- produit + catégorie'
SELECT
    p.name AS product,
    p.stock,
    p.price,
    c.name AS category,
    c.description
FROM products p
INNER JOIN categories AS c
    ON c.id = p.category_id;

\echo '     -- client + commandes' 
SELECT
    CONCAT(c.firstname, ' ', c.lastname) AS customer,
    o.id AS order_id,
    o.ordered_at,
    o.status
FROM customers c
INNER JOIN orders o
    ON c.id = o.customer_id
ORDER BY
    c.lastname,
    o.ordered_at;



\echo '====== CASE ======'

\echo '     -- Créer une colonne :'

\echo '     ``text'
\echo '         Petit client'

\echo '         Client régulier'

\echo '         Gros client'
\echo '     ``'

\echo 'selon le nombre de commandes.'
SELECT
    CONCAT(c.firstname,' ',c.lastname) AS customer,

    COUNT(DISTINCT o.id) AS number_orders,

    CASE
        WHEN COUNT(DISTINCT o.id) < 3 THEN 'Small customer'
        WHEN COUNT(DISTINCT o.id) <= 6 THEN 'Regular customer'
        ELSE 'Big customer'
    END AS customer_category

FROM customers c
INNER JOIN orders o
    ON c.id = o.customer_id

GROUP BY
    c.id,
    c.firstname,
    c.lastname

ORDER BY number_orders DESC;

\echo '====== COALESCE ======'

\echo 'Afficher :'

\echo '     ``text'
\echo '         Unknown city'
\echo '     ``'

\echo 'si une ville est `NULL`.'
SELECT
    CONCAT(firstname, ' ', lastname) AS customer,
    COALESCE(city, 'Unknown city') AS city
FROM customers;


\echo '====== Sous-requêtes ======'

\echo '     -- produits plus chers que la moyenne'
SELECT
    name AS product,
    price
FROM products
WHERE price > (
    SELECT
        AVG(price) AS average_price
    FROM products
);

\echo '     -- clients ayant dépensé plus que la moyenne'
SELECT
    CONCAT(c.firstname,' ',c.lastname) AS customer,

    SUM(oi.quantity * oi.unit_price) AS total_spent

FROM customers c

INNER JOIN orders o
    ON c.id = o.customer_id

INNER JOIN order_items oi
    ON oi.order_id = o.id

GROUP BY
    c.id,
    c.firstname,
    c.lastname

HAVING SUM(oi.quantity * oi.unit_price) >
(
    SELECT
        AVG(customer_total)

    FROM
    (
        SELECT
            SUM(quantity * unit_price) AS customer_total

        FROM orders o

        INNER JOIN order_items oi
            ON oi.order_id = o.id

        GROUP BY o.customer_id
    ) AS totals
)

ORDER BY total_spent DESC;

\echo '     -- catégorie dont le prix moyen est le plus élevé'
SELECT
    c.name,

    ROUND(AVG(p.price),2) AS average_price

FROM products p

INNER JOIN categories c
    ON c.id = p.category_id

GROUP BY
    c.id,
    c.name

ORDER BY average_price DESC

LIMIT 1;


\echo '====== CTE ======'

\echo 'Créer plusieurs CTE :'

\echo '     ``text'
\echo '         sales_per_product'

\echo '         sales_per_category'

\echo '         customer_summary'
\echo '     ``'

\echo 'Puis construire le tableau de bord final.'
WITH sales_per_product AS
(
    SELECT
        product_id,

        SUM(quantity) AS total_quantity,

        SUM(quantity * unit_price) AS total_sales

    FROM order_items

    GROUP BY product_id
),

sales_per_category AS
(
    SELECT
        p.category_id,

        SUM(oi.quantity * oi.unit_price) AS total_sales

    FROM order_items oi

    INNER JOIN products p
        ON p.id = oi.product_id

    GROUP BY p.category_id
),

customer_summary AS
(
    SELECT
        c.id,

        CONCAT(c.firstname,' ',c.lastname) AS customer,

        COALESCE(c.city,'Unknown city') AS city,

        COUNT(DISTINCT o.id) AS orders_count,

        SUM(oi.quantity * oi.unit_price) AS total_spent

    FROM customers c

    INNER JOIN orders o
        ON o.customer_id = c.id

    INNER JOIN order_items oi
        ON oi.order_id = o.id

    GROUP BY
        c.id,
        c.firstname,
        c.lastname,
        c.city
)

SELECT

    p.name AS product,

    spp.total_quantity,

    spp.total_sales,

    c.name AS category,

    spc.total_sales AS category_sales,

    cs.customer,

    cs.city,

    cs.orders_count,

    cs.total_spent

FROM sales_per_product spp

INNER JOIN products p
    ON p.id = spp.product_id

INNER JOIN sales_per_category spc
    ON spc.category_id = p.category_id

INNER JOIN categories c
    ON c.id = p.category_id

CROSS JOIN customer_summary cs

ORDER BY
    cs.total_spent DESC,
    spp.total_sales DESC;

    

\echo '====== Vues ======'

\echo 'Créer par exemple :'

\echo '     ``text'
\echo '         sales_details'

\echo '         customer_orders'

\echo '         category_sales'
\echo '     ``'
/*
CREATE VIEW sales_details AS
SELECT
    o.id AS order_id,
    CONCAT(c.firstname,' ',c.lastname) AS customer,
    p.name AS product,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS total
FROM order_items oi
INNER JOIN orders o
    ON oi.order_id = o.id
INNER JOIN customers c
    ON o.customer_id = c.id
INNER JOIN products p
    ON oi.product_id = p.id;


CREATE VIEW customer_orders AS
SELECT
    CONCAT(c.firstname,' ',c.lastname) AS customer,
    COUNT(DISTINCT o.id) AS number_orders,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
INNER JOIN orders o
    ON c.id = o.customer_id
INNER JOIN order_items oi
    ON oi.order_id = o.id
GROUP BY
    c.id,
    c.firstname,
    c.lastname;


CREATE VIEW category_sales AS
SELECT
    c.name AS category,
    SUM(oi.quantity) AS quantity_sold,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.id
INNER JOIN categories c
    ON p.category_id = c.id
GROUP BY
    c.id,
    c.name;
*/

\echo ''
\echo '========================================='
\echo 'Sales Analytics Dashboard'
\echo '========================================='
\echo ''

\echo '----- Nombre de clients'
SELECT
    COUNT(*) AS number_customers
FROM customers;

\echo '----- Nombre de commandes'
SELECT
    COUNT(*) AS number_orders
FROM orders;

\echo '----- Nombre de produits'
SELECT
    COUNT(*) AS number_products
FROM products;

\echo '----- Nombre de catégories'
SELECT
    COUNT(*) AS number_categories
FROM categories;

\echo '----- Chiffre d affaires total'
SELECT
    ROUND(SUM(quantity * unit_price), 2) AS total_revenue
FROM order_items;

\echo '----- Panier moyen'
SELECT
    ROUND(AVG(order_total), 2) AS average_order
FROM (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) AS orders_summary;

\echo '----- Produit le plus vendu'
SELECT
    p.name,
    SUM(oi.quantity) AS quantity_sold
FROM order_items oi
INNER JOIN products p
    ON p.id = oi.product_id
GROUP BY
    p.id,
    p.name
ORDER BY quantity_sold DESC
LIMIT 1;

\echo '----- Produit générant le plus de chiffre d affaires'
SELECT
    p.name,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
INNER JOIN products p
    ON p.id = oi.product_id
GROUP BY
    p.id,
    p.name
ORDER BY revenue DESC
LIMIT 1;

\echo '----- Catégorie la plus rentable'
SELECT
    c.name,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM order_items oi
INNER JOIN products p
    ON p.id = oi.product_id
INNER JOIN categories c
    ON c.id = p.category_id
GROUP BY
    c.id,
    c.name
ORDER BY revenue DESC
LIMIT 1;

\echo '----- Meilleur client'
SELECT
    CONCAT(c.firstname, ' ', c.lastname) AS customer,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
INNER JOIN orders o
    ON c.id = o.customer_id
INNER JOIN order_items oi
    ON oi.order_id = o.id
GROUP BY
    c.id,
    c.firstname,
    c.lastname
ORDER BY total_spent DESC
LIMIT 1;

\echo '----- Ville ayant généré le plus de ventes'
SELECT
    COALESCE(c.city, 'Unknown city') AS city,
    SUM(oi.quantity * oi.unit_price) AS revenue
FROM customers c
INNER JOIN orders o
    ON c.id = o.customer_id
INNER JOIN order_items oi
    ON oi.order_id = o.id
GROUP BY c.city
ORDER BY revenue DESC
LIMIT 1;

\echo '----- Commandes terminées'
SELECT
    COUNT(*) AS completed_orders
FROM orders
WHERE status = 'Completed';

\echo '----- Commandes en attente'
SELECT
    COUNT(*) AS pending_orders
FROM orders
WHERE status = 'Pending';

\echo '----- Commandes annulées'
SELECT
    COUNT(*) AS cancelled_orders
FROM orders
WHERE status = 'Cancelled';