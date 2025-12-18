SELECT
    pz.name AS pizzeria_name
FROM
    person_visits AS pv
JOIN
    person AS p ON pv.person_id = p.id
JOIN
    pizzeria AS pz ON pv.pizzeria_id = pz.id
GROUP BY
    pz.name
HAVING
    COUNT(CASE WHEN p.gender = 'female' THEN 1 END) > COUNT(CASE WHEN p.gender = 'male' THEN 1 END)
    OR
    COUNT(CASE WHEN p.gender = 'male' THEN 1 END) > COUNT(CASE WHEN p.gender = 'female' THEN 1 END)
ORDER BY
    pizzeria_name;
