SELECT p.name AS pizzeria_name
FROM person_visits pv
JOIN person pn ON pv.person_id = pn.id
JOIN pizzeria p ON pv.pizzeria_id = p.id
WHERE pn.name = 'Andrey'

EXCEPT

SELECT p.name AS pizzeria_name
FROM person_order po
JOIN person pn ON po.person_id = pn.id
JOIN menu m ON po.menu_id = m.id
JOIN pizzeria p ON m.pizzeria_id = p.id
WHERE pn.name = 'Andrey'

ORDER BY pizzeria_name;