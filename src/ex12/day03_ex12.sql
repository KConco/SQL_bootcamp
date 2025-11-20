INSERT INTO person_order (id, person_id, menu_id, order_date)
SELECT
    (SELECT MAX(id) FROM person_order) + s.person_id AS id,
    s.person_id AS person_id,
    (SELECT id FROM menu WHERE pizza_name = 'greek pizza') AS menu_id,
    '2022-02-25' AS order_date
FROM generate_series(
    (SELECT MIN(id) FROM person),
    (SELECT MAX(id) FROM person)
) AS s(person_id);
