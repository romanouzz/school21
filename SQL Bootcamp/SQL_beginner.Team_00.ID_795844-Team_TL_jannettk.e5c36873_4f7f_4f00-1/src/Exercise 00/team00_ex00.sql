CREATE TABLE travel_costs (
    point1 CHAR(1),
    point2 CHAR(1),
    cost INTEGER
);

INSERT INTO travel_costs (point1, point2, cost) VALUES
('a', 'b', 10),
('a', 'c', 15),
('a', 'd', 20),
('b', 'a', 10),
('b', 'c', 35),
('b', 'd', 25),
('c', 'a', 15),
('c', 'b', 35),
('c', 'd', 30),
('d', 'a', 20),
('d', 'b', 25),
('d', 'c', 30);

WITH RECURSIVE tour_paths AS (  
    SELECT 
        ARRAY['a'::bpchar] AS path,
        0 AS total_cost, 
        'a'::bpchar AS current_city 
    UNION ALL 
    SELECT 
        tp.path || tc.point2 AS path, 
        tp.total_cost + tc.cost AS total_cost,  
        tc.point2 AS current_city 
    FROM tour_paths tp
    JOIN travel_costs tc ON tc.point1 = tp.current_city 
    WHERE tc.point2 != ALL(tp.path)  
    AND array_length(tp.path, 1) < 4 
),
complete_tours AS ( 
    SELECT 
        path || 'a'::bpchar AS tour,  
        total_cost + ( 
            SELECT cost 
            FROM travel_costs 
            WHERE point1 = current_city AND point2 = 'a'::bpchar
        ) AS total_cost
    FROM tour_paths
    WHERE array_length(path, 1) = 4  
    AND EXISTS (
        SELECT 1 
        FROM travel_costs 
        WHERE point1 = current_city AND point2 = 'a'::bpchar
    ) 
)
SELECT 
    total_cost AS "total cost", 
    '{' || array_to_string(tour, ', ') || '}' AS tour
FROM complete_tours
WHERE total_cost = (SELECT MIN(total_cost) FROM complete_tours) 
ORDER BY tour;