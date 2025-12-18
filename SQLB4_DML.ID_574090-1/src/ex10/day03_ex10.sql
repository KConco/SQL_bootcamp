INSERT INTO person_order (id, person_id, menu_id, order_date)
VALUES
    ((SELECT MAX(id) FROM person_order) + 1,
     (SELECT id FROM person WHERE name = 'Denis'),
     (SELECT m.id FROM menu m JOIN pizzeria pz ON m.pizzeria_id = pz.id WHERE m.pizza_name = 'sicilian pizza' AND pz.name = 'Dominos'),
     '2022-02-24'),
    ((SELECT MAX(id) FROM person_order) + 2,
     (SELECT id FROM person WHERE name = 'Irina'),
     (SELECT m.id FROM menu m JOIN pizzeria pz ON m.pizzeria_id = pz.id WHERE m.pizza_name = 'sicilian pizza' AND pz.name = 'Dominos'),
     '2022-02-24');
