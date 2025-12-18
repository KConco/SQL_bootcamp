SELECT
    p.name AS person_name,
    m.pizza_name,
    m.price,
    CASE
        WHEN (m.price - (m.price * pd.discount / 100)) = TRUNC(m.price - (m.price * pd.discount / 100))
        THEN CAST((m.price - (m.price * pd.discount / 100)) AS INT)
        ELSE ROUND(m.price - (m.price * pd.discount / 100), 2)
    END AS discount_price,
    pz.name AS pizzeria_name
FROM
    person_order po
JOIN
    menu m ON po.menu_id = m.id
JOIN
    pizzeria pz ON m.pizzeria_id = pz.id
JOIN
    person p ON po.person_id = p.id
JOIN
    person_discounts pd ON p.id = pd.person_id AND pz.id = pd.pizzeria_id
ORDER BY
    person_name,
    pizza_name;