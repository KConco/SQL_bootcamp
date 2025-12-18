SELECT
    m.pizza_name,
    m.price,
    pz.name AS pizzeria_name
FROM
    menu AS m
JOIN
    pizzeria AS pz ON m.pizzeria_id = pz.id
WHERE
    m.id IN (
        SELECT id FROM menu
        EXCEPT
        SELECT menu_id FROM person_order
    )
ORDER BY
    m.pizza_name,
    m.price;
