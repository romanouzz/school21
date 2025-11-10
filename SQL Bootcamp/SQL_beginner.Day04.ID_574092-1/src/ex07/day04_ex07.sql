INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
VALUES ((SELECT max(id) + 1 FROM person_visits),
        (SELECT id FROM person WHERE name = 'Dmitriy'),
        ( SELECT pizzeria.id 
          FROM pizzeria 
            INNER JOIN menu 
              ON menu.pizzeria_id = pizzeria.id
              AND price < 800
              AND menu.pizza_name != 'Papa Johns'
          LIMIT 1),
        '2022-01-08');

REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;