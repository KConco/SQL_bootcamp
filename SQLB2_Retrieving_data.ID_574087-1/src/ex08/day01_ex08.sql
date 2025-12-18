SELECT
    order_date,
    CONCAT(name, ' (age:', age, ')') AS person_information
FROM
    (SELECT person.id AS person_id, name, age, gender, address FROM person) AS p
NATURAL JOIN person_order
ORDER BY order_date, person_information;
