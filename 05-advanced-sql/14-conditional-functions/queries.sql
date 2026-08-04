\echo ''
\echo '==========================================='
\echo 'Exercice 1 - CASE'
\echo '==========================================='
\echo ''

-- Écrire les requêtes permettant de :

\echo '- classer les médicaments selon leur prix :'
\echo '     - Cheap (< 5)'
\echo '     - Affordable (5 à 15)'
\echo '     - Expensive (> 15)'
SELECT 
    name,
    price,
    CASE 
        WHEN price < 5 THEN 'Cheap'
        WHEN (price BETWEEN 5 AND 15) THEN 'Affordable'
        ELSE 'Expensive'
    END AS price_category
FROM medicines;

\echo '- afficher le niveau de stock :'
\echo '     - Low'
\echo '     - Medium'
\echo '     - High'
SELECT
    name,
    stock,
    CASE
        WHEN stock < 20 THEN 'Low'
        WHEN stock <= 100 THEN 'Medium'
        ELSE 'High'
    END AS stock_category
FROM medicines;

\echo '- afficher le statut dexpiration :'
\echo '     - Expired'
\echo '     - Valid'
SELECT 
    name,
    expiration_date,
    CASE 
        WHEN expiration_date < CURRENT_DATE THEN 'Expired' 
        ELSE 'Valid'
    END AS medicine_status
FROM medicines;


\echo ''
\echo '==========================================='
\echo 'Exercice 2 - COALESCE'
\echo '==========================================='
\echo ''

-- Modifier temporairement quelques données afin de créer des valeurs `NULL`, puis écrire les requêtes permettant de :

\echo '- afficher une description par défaut ;'
-- Modification
/*UPDATE categories
SET description = Null
WHERE id = 6; */-- 6 | Dermatology | Skin care medicines
SELECT 
    name, 
    COALESCE(description, 'No description') AS description
FROM categories;

\echo '- afficher une adresse de fournisseur par défaut ;'
-- L'adresse est obligatoire
/*ALTER TABLE suppliers
ALTER COLUMN address
DROP NOT NULL; */
-- Modification d'une adresse en null
/*UPDATE suppliers
SET address = NULL
WHERE id = 5;*/
SELECT 
    name,
    COALESCE(address, 'No address') AS address
FROM suppliers;

\echo '- afficher une date d expiration par défaut.'
SELECT 
    name,
    COALESCE(expiration_date, DATE '2027-02-15') AS expiration_date
FROM medicines;


\echo ''
\echo '==========================================='
\echo 'Exercice 3 - NULLIF'
\echo '==========================================='
\echo ''

-- Écrire les requêtes permettant de :

\echo '- transformer un stock égal à 0 en `NULL` ;'
SELECT 
    name,
    NULLIF(stock, 0) 
FROM medicines;

\echo '- éviter une division par zéro avec `NULLIF()` ;'
SELECT 
    SUM(stock)/NULLIF(COUNT(stock), 0) AS average_stock
FROM medicines;

\echo '- comparer deux colonnes avec `NULLIF()`.'
SELECT 
    name,
    category_id,
    supplier_id,
    NULLIF(category_id, supplier_id) AS different_id
FROM medicines;


\echo ''
\echo '==========================================='
\echo 'Exercice 4 - Combiner plusieurs fonctions'
\echo '==========================================='
\echo ''
\echo ' ======= Combiner CASE et COALESCE'
\echo 'Énoncé :'
\echo 'Affichez la liste de tous les médicaments. Pour chaque médicament,'
\echo 'vous devez afficher son nom, son prix, et sa description de catégorie.' 
\echo 'Si la catégorie na pas de description, affichez le texte "Non spécifiée". '
\echo 'Ajoutez une colonne nommée classement_prix qui affiche "Abordable" si le prix est inférieur à 15,'
\echo 'et "Onéreux" si le prix est égal ou supérieur à 15.'
\echo ''

SELECT 
    m.name AS medicine, 
    m.price,
    c.name AS category,
    COALESCE(c.description, 'Non spécifiée') AS description,
    CASE
        WHEN m.price < 15 THEN 'Abordable'
        ELSE 'Onéreux'
    END AS price_classment
FROM medicines m
INNER JOIN categories c
    ON c.id = m.category_id;
    
\echo ''
\echo ' ======= Utiliser CASE avec GROUP BY'

\echo 'Énoncé :'
\echo 'Vous devez analyser l état des stocks de la pharmacie.' 
\echo 'Créez trois groupes de stocks basés sur la quantité de chaque médicament :'
\echo '* "Critique" (entre 0 et 10 unités)'
\echo '* "Modéré" (entre 11 et 50 unités)'
\echo '* "Optimal" (plus de 50 unités)'

\echo 'Regroupez vos données selon ces trois catégories pour afficher ' 
\echo 'le nom du groupe de stock, le nombre de médicaments uniques appartenant à ce groupe,' 
\echo 'et la valeur totale moyenne de leur prix.'

SELECT
    CASE
        WHEN stock <= 10 THEN 'Critique'
        WHEN stock <= 50 THEN 'Modéré'
        ELSE 'Optimal'
    END AS stock_category,
    COUNT(id) AS number_medicine,
    AVG(price) AS average_price
FROM medicines
GROUP BY stock_category;


\echo ' ======= Utiliser NULLIF avec une fonction d agrégation'
\echo 'Énoncé :'
\echo 'Calculez le prix moyen des médicaments pour chaque catégorie.' 
\echo 'Cependant, si une catégorie ne contient aucun médicament ou '
\echo 'si la somme totale des prix de la catégorie est égale à zéro, '
\echo 'le résultat de la division pourrait poser problème ou afficher un zéro non représentatif. '
\echo 'Utilisez NULLIF au sein de votre calcul d agrégation pour vous assurer que '
\echo 'si la somme des prix est égale à 0, la requête retourne explicitement NULL '
\echo 'pour cette catégorie plutôt que le chiffre 0.'


SELECT
    c.name AS category,
    SUM(m.price*m.stock)/NULLIF(SUM(m.stock), 0) AS average_price
FROM medicines m
INNER JOIN categories c
    ON c.id = m.category_id
GROUP BY c.id, c.name;