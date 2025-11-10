WITH all_days AS (
    SELECT generate_series('2022-01-01', '2022-01-10', INTERVAL '1 day')::date AS day
)
SELECT day AS missing_date
FROM all_days
LEFT JOIN person_visits pv ON all_days.day = pv.visit_date 
    AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.visit_date IS NULL
ORDER BY missing_date;