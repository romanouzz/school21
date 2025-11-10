DROP INDEX IF EXISTS idx_person_name;
CREATE INDEX idx_person_name ON person (UPPER(name));

SET ENABLE_SEQSCAN = OFF;

EXPLAIN ANALYZE
SELECT name
FROM person
WHERE name = 'Elvira';

SET ENABLE_SEQSCAN = ON;