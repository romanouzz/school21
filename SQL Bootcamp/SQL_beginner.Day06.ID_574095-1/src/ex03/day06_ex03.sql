DROP INDEX IF EXISTS idx_person_discounts_unique;
CREATE UNIQUE INDEX idx_person_discounts_unique ON person_discounts (person_id, pizzeria_id);

SET ENABLE_SEQSCAN = OFF;

EXPLAIN ANALYSE
SELECT *
FROM person_discounts
WHERE person_id = 2
  AND pizzeria_id = 2;
SET ENABLE_SEQSCAN = ON;