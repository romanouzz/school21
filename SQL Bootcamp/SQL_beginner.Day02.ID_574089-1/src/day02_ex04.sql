SELECT 
    COALESCE(m.pizza_name, 'no matching pizza') AS pizza_name,
    pz.name AS pizzeria_name,
    COALESCE(m.price::text, '-') AS price
FROM pizzeria pz
FULL JOIN menu m ON pz.id = m.pizzeria_id 
    AND (m.pizza_name LIKE '%mushroom%' OR m.pizza_name LIKE '%pepperoni%')
WHERE pz.name IS NOT NULL 
    AND m.pizza_name IS NOT NULL
ORDER BY pizza_name, pizzeria_name