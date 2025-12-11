WITH visits AS (
    SELECT p.name, COUNT(pv.pizzeria_id) AS visit_count
    FROM person_visits pv
    JOIN pizzeria p ON pv.pizzeria_id = p.id
    GROUP BY p.name
),
orders AS (
    SELECT p.name, COUNT(po.person_id) AS order_count
    FROM person_order po
    JOIN menu m ON po.menu_id = m.id
    JOIN pizzeria p ON m.pizzeria_id = p.id
    GROUP BY p.name
)
SELECT
    COALESCE(v.name, o.name) AS name,
    COALESCE(v.visit_count, 0) + COALESCE(o.order_count, 0) AS total_count
FROM visits v
FULL OUTER JOIN orders o ON v.name = o.name
ORDER BY total_count DESC, name ASC;