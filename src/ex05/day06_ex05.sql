COMMENT ON TABLE person_discounts IS 'Таблица персональных скидок для клиентов в пиццериях.';
COMMENT ON COLUMN person_discounts.id IS 'Первичный ключ таблицы.';
COMMENT ON COLUMN person_discounts.person_id IS 'Идентификатор клиента (внешний ключ к таблице person).';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Идентификатор пиццерии (внешний ключ к таблице pizzeria).';
COMMENT ON COLUMN person_discounts.discount IS 'Размер персональной скидки в процентах.';
