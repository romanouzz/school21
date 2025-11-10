SELECT all_days::date AS missing_date
FROM generate_series('2022-01-01', '2022-01-10', INTERVAL '1 day') AS all_days
LEFT JOIN person_visits pv ON all_days::date = pv.visit_date 
    AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.visit_date IS NULL
ORDER BY missing_date;