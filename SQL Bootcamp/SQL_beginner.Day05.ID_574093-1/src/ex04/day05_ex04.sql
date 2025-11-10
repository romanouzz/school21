DROP INDEX IF EXISTS idx_menu_unique;
CREATE UNIQUE INDEX idx_menu_unique ON menu(pizzeria_id, pizza_name);

SET enable_seqscan = OFF;
EXPLAIN ANALYZE
    SELECT pizzeria_id, pizza_name, price
    FROM menu
    WHERE pizza_name = 'sicilian pizza' AND pizzeria_id = 2;
	
SET enable_seqscan = ON;