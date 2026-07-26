\echo ''
\echo '==========================='
\echo 'Exercice 1 - CURRENT_DATE'
\echo '==========================='
\echo ''

\echo '     -- afficher la date du jour ;'
SELECT CURRENT_DATE;

\echo '     -- afficher la date de demain ;'
SELECT CURRENT_DATE + INTERVAL '1 day';

\echo '     -- afficher la date d hier.'
SELECT CURRENT_DATE - INTERVAL '1 day';


\echo ''
\echo '=========================================='
\echo 'Exercice 2 - CURRENT_TIMESTAMP et NOW()'
\echo '=========================================='
\echo ''

\echo '     -- afficher la date et l heure actuelles avec `CURRENT_TIMESTAMP` ;'
SELECT CURRENT_TIMESTAMP;

\echo '     -- afficher la date et l heure actuelles avec `NOW()` ;'
SELECT NOW();

\echo '     -- comparer les deux résultats.'
SELECT NOW() = CURRENT_TIMESTAMP;


\echo ''
\echo '========================='
\echo 'Exercice 3 - INTERVAL'
\echo '========================='
\echo ''

\echo '     -- ajouter 7 jours à la date actuelle ;'
SELECT CURRENT_DATE + INTERVAL '7 days';

\echo '     -- ajouter 1 mois ;'
SELECT CURRENT_DATE + INTERVAL '1 month';

\echo '     -- ajouter 1 année ;'
SELECT CURRENT_DATE + INTERVAL '1 year';

\echo '     -- retirer 10 jours ;'
SELECT CURRENT_DATE - INTERVAL '10 days';

\echo '     -- retirer 2 semaines.'
SELECT CURRENT_DATE - INTERVAL '2 weeks';



\echo ''
\echo '=================================================='
\echo 'Exercice 4 - Calculs sur les dates'
\echo '=================================================='
\echo ''

\echo '     -- afficher les étudiants inscrits aujourd hui ;'
SELECT matricule, firstname, lastname, enrolled_at
FROM students
WHERE DATE(enrolled_at) = CURRENT_DATE;

\echo '     -- afficher les étudiants inscrits au cours des 30 derniers jours ;'
SELECT matricule, firstname, lastname, enrolled_at
FROM students
WHERE enrolled_at >= (NOW()- INTERVAL '30 days'); 

\echo '     -- afficher les étudiants nés avant le 1er janvier 2004 ;'
SELECT matricule, firstname, lastname, birthdate
FROM students
WHERE birthdate < '2004-01-01'; 

\echo '     -- afficher les étudiants nés après le 1er janvier 2005.'
SELECT matricule, firstname, lastname, birthdate
FROM students
WHERE birthdate > '2005-01-01';


\echo ''
\echo '=================================================='
\echo 'Exercice 5 - Combiner plusieurs notions'
\echo '=================================================='
\echo ''

\echo '     -- afficher les étudiants actifs inscrits après le 1er janvier 2025 ;'
SELECT matricule, firstname, lastname, is_active, enrolled_at
FROM students
WHERE is_active AND enrolled_at > '2025-01-01';

\echo '     -- afficher les enseignants embauchés durant les deux dernières années ;'
SELECT firstname, lastname, hired_at 
FROM teachers
WHERE hired_at >= NOW() - INTERVAL '2 years'; -- WHERE hired_at BETWEEN (NOW() - INTERVAL '2 years') AND NOW();

\echo '     -- afficher les cinq étudiants les plus récemment inscrits ;'
SELECT matricule, firstname, lastname, enrolled_at
FROM students
ORDER BY enrolled_at DESC
LIMIT 5;

\echo '     -- afficher les étudiants triés par date de naissance.'
SELECT matricule, firstname, lastname, birthdate
FROM students
ORDER BY birthdate ASC;