SELECT
    common_days.action_date,
    p.name AS person_name
FROM
    (
        SELECT visit_date AS action_date, person_id
        FROM person_visits
        INTERSECT
        SELECT order_date, person_id
        FROM person_order
    ) AS common_days
JOIN
    person p ON p.id = common_days.person_id
ORDER BY
    action_date ASC,
    person_name DESC;
