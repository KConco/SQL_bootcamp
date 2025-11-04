SELECT all_days.day::date AS missing_date
FROM generate_series('2022-01-01'::date, '2022-01-10'::date, '1 day') AS all_days(day)
LEFT JOIN person_visits pv ON all_days.day = pv.visit_date AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.id IS NULL
ORDER BY missing_date;
