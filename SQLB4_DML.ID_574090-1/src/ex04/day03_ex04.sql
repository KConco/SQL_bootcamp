SELECT
    pz.name AS pizzeria_name
FROM
    person_order po
JOIN
    menu m ON po.menu_id = m.id
JOIN
    pizzeria pz ON m.pizzeria_id = pz.id
JOIN
    person p ON po.person_id = p.id
GROUP BY
    pz.name
HAVING
    COUNT(DISTINCT p.gender) = 1
ORDER BY
    pizzeria_name;

