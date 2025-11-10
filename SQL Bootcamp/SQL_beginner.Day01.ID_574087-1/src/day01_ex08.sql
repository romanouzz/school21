SELECT 
    order_date,
    name || ' (возраст:' || age || ')' AS person_information
FROM person_order
NATURAL JOIN (
    SELECT id AS person_id, name, age, gender, address
    FROM person
) AS person_modified
ORDER BY order_date ASC, person_information ASC;