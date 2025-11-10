COMMENT ON TABLE person_discounts IS 'Таблица для хранения персональных скидок клиентов в пиццериях.';

COMMENT ON COLUMN person_discounts.id IS 'Уникальный идентификатор записи о скидке. Первичный ключ.';
COMMENT ON COLUMN person_discounts.person_id IS 'Идентификатор клиента. Внешний ключ к таблице person.';
COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Идентификатор пиццерии. Внешний ключ к таблице pizzeria.';
COMMENT ON COLUMN person_discounts.discount IS 'Размер скидки в процентах. Диапазон значений: от 0 до 100.';