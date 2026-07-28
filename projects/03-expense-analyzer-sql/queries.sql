\echo 'Expense Analyzer'
\echo ''

\echo '     -- toutes les dépenses ;'
SELECT *
FROM expenses;

\echo '     -- dépenses supérieures à 100 € ;'
SELECT * 
FROM expenses
WHERE amount > 100;

\echo '     -- dépenses du mois de janvier ;' 
SELECT *
FROM expenses
WHERE expense_date BETWEEN '2026-01-01' AND '2026-01-31';

\echo '     -- dépenses "Food".' 
SELECT *
FROM expenses
WHERE category = 'Food';

\echo '     -- description terminant par bill'
SELECT *
FROM expenses
WHERE description LIKE '%bill';

\echo '     -- category contenant "ter"'
SELECT *
FROM expenses
WHERE category ILIKE '%Ter%';

\echo '     -- les prix entre 50 et 100'
SELECT * 
from expenses
WHERE amount 
BETWEEN 50 AND 120
ORDER BY amount DESC;

\echo '     -- certains category'
SELECT *
FROM expenses
WHERE category IN (
    'Education',
    'Health',
    'Food'
);

\echo '     -- dépenses des 30 derniers jours ;'
SELECT * 
FROM expenses
WHERE expense_date >= (CURRENT_DATE - INTERVAL '30 days');

\echo '     -- dépenses avant une certaine date.'
SELECT *
FROM expenses
WHERE WHERE expense_date < '2026-02-01';

\echo '     -- catégories en majuscules ;'
SELECT id, UPPER(category) AS upper_category
FROM expenses;

\echo '     -- descriptions en minuscules ;'
SELECT id, category, LOWER(description) AS lower_description
FROM expenses;

\echo '     -- longueur des descriptions.'
SELECT id, description, LENGTH(description) AS description_length
FROM expenses;

\echo '     -- nombre de dépenses ;'
SELECT COUNT(*) as number_expenses
FROM expenses;

\echo '     -- total dépensé ;'
SELECT SUM(amount) AS total_expense
FROM expenses;

\echo '     -- dépense moyenne ;'
SELECT AVG(amount) AS average_expense
FROM expenses;

\echo '     -- plus petite dépense ;'
SELECT MIN(amount) AS lowest_expense
FROM expenses;

\echo '     -- plus grosse dépense.'
SELECT MAX(amount) AS largest_expense
FROM expenses;

\echo '     -- total par catégorie ;'
SELECT 
    category,
    SUM(amount) as total_expense
FROM expenses
GROUP BY category
ORDER BY total_expense DESC;

\echo '     -- moyenne par catégorie ;'
SELECT
    category,
    AVG(amount) AS average_expense
FROM expenses
GROUP BY category
ORDER BY average_expense DESC;

\echo '     -- nombre de dépenses par catégorie.'
SELECT 
    category,
    COUNT(*) as number_expense
FROM expenses
GROUP BY category
ORDER BY number_expense DESC;

\echo '     -- catégories dont le total dépasse 500 € ;'
SELECT 
    category,
    SUM(amount) as total_expense
FROM expenses
GROUP BY category
HAVING SUM(amount) > 500
ORDER BY total_expense DESC;

\echo '     -- catégories ayant au moins trois dépenses.'
SELECT 
    category,
    COUNT(*) as number_expense
FROM expenses
GROUP BY category
HAVING COUNT(*) >= 3
ORDER BY number_expense DESC;

\echo ''
\echo '========== EXPENSE DASHBOARD =========='
\echo '     -- Expenses'
SELECT 
    COUNT(*) AS number_expense,
    COUNT(DISTINCT category) AS number_categories,
    SUM(amount) as total_expense,
    AVG(amount) as average_expense,
    MIN(amount) AS lowest_expense,
    MAX(amount) AS largest_expense
FROM expenses;

\echo '     -- Catégorie la plus utilisée'
SELECT 
    category,
    COUNT(*) AS number_expenses
FROM expenses
GROUP BY category
ORDER BY COUNT(*) DESC
LIMIT 1;

\echo '     -- Catégorie ayant le plus dépensé'
SELECT 
    category,
    SUM(amount) AS total_expense
FROM expenses
GROUP BY category
ORDER BY total_expense DESC
LIMIT 1;

\echo '     -- Dépense la plus récente'
SELECT 
    category,
    description,
    amount,
    expense_date
FROM expenses
ORDER BY expense_date DESC
LIMIT 1;

\echo '     -- Dépense la plus ancienne'
SELECT 
    category,
    description,
    amount,
    expense_date
FROM expenses
ORDER BY expense_date ASC
LIMIT 1;