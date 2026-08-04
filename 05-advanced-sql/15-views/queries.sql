\echo ''
\echo '==========================================='
\echo 'Exercice 1 - CREATE VIEW'
\echo '==========================================='
\echo '' 

\echo 'Puis afficher leur contenu.'

\echo '-- medicines_with_categories'
SELECT * 
FROM medicines_with_categories;
\echo '-- medicines_with_suppliers'
SELECT *
FROM medicines_with_suppliers;
\echo '-- medicines_complete'
SELECT *
FROM medicines_complete;

\echo ''
\echo '==========================================='
\echo 'Exercice 3 - Utiliser les vues'
\echo '==========================================='
\echo ''

--Écrire les requêtes permettant de :

\echo '- afficher tous les médicaments via une vue ;'
SELECT 
    medicine_id,
    medicine
FROM medicines_complete;

\echo '- filtrer les médicaments dont le stock est inférieur à 20 ;'
SELECT 
    medicine_id,
    medicine
FROM medicines_complete
WHERE stock < 20;

\echo '- trier les médicaments par prix décroissant ;'
SELECT 
    medicine_id,
    medicine,
    price
FROM medicines_complete
ORDER BY price DESC;

\echo '- rechercher les médicaments d une catégorie donnée. (Antibiotics)'
SELECT 
    medicine_id,
    medicine
FROM medicines_complete
WHERE category = 'Antibiotics';

\echo ''
\echo '==========================================='
\echo 'Exercice 5 - Mise à jour des vues'
\echo '==========================================='
\echo '' 

\echo 'Tester :'

\echo '- INSERT - UPDATE - DELETE'

/*INSERT INTO categories_view (name, description)
VALUES ('Medical Equipment', 'Medical devices');

UPDATE categories_view
SET description = 'Updated description'
WHERE id = 1;

DELETE FROM categories_view
WHERE id = 7;*/

\echo 'Observer le comportement.' 
\echo 'L insertion, la modification et la suppression marchent'

\echo 'Puis tenter les mêmes opérations sur une vue contenant un `JOIN`. (medicines_complete)'
/*
UPDATE medicines_complete
SET price = 12
WHERE medicine = 'Paracetamol';
*/
\echo 'Observation'
\echo 'DETAIL:  Views that do not select from a single table or view are not automatically updatable.'
\echo 'HINT:  To enable updating the view, provide an INSTEAD OF UPDATE trigger or an unconditional ON UPDATE DO INSTEAD rule.'