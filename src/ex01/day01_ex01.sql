
SELECT object_name
FROM (
    SELECT name AS object_name, 1 AS sort_order
    FROM person
    UNION ALL
    SELECT pizza_name AS object_name, 2 AS sort_order
    FROM menu
  ) AS temp_table
ORDER BY
    temp_table.sort_order, temp_table.object_name;