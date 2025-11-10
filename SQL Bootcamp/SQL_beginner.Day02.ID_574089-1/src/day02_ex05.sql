SELECT p.name
FROM person p
FULL JOIN (
    SELECT id 
    FROM person 
    WHERE gender = 'female' AND age > 25
) filtered ON p.id = filtered.id
WHERE filtered.id IS NOT NULL
ORDER BY p.name;