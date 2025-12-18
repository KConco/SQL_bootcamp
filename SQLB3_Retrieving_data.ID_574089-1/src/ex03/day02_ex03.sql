WITH v_generated_dates AS (
    SELECT generate_series('2022-01-01'::date, '2022-01-10'::date, '1 day') AS generated_date
)
SELECT generated_date AS missing_date
FROM v_generated_dates
LEFT JOIN person_visits pv ON v_generated_dates.generated_date = pv.visit_date AND (pv.person_id = 1 OR pv.person_id = 2)
WHERE pv.id IS NULL
ORDER BY missing_date;