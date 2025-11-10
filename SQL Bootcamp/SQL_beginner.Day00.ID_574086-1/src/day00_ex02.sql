-- Первый оператор со знаками сравнения
SELECT name, rating, 'operator1' as source
FROM pizzeria
WHERE rating >= 3.5 AND rating <= 5

UNION ALL

-- Второй оператор с BETWEEN
SELECT name, rating, 'operator2' as source
FROM pizzeria
WHERE rating BETWEEN 3.5 AND 5

ORDER BY source, rating;