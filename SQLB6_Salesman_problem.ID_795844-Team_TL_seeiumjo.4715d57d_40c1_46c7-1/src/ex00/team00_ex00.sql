CREATE TABLE IF NOT EXISTS graph (
    point1 VARCHAR(1),
    point2 VARCHAR(1),
    cost INTEGER
);

TRUNCATE TABLE graph;

INSERT INTO graph (point1, point2, cost) VALUES
('a', 'b', 10),
('b', 'a', 10),
('a', 'c', 15),
('c', 'a', 15),
('a', 'd', 20),
('d', 'a', 20),
('b', 'c', 35),
('c', 'b', 35),
('b', 'd', 25),
('d', 'b', 25),
('c', 'd', 30),
('d', 'c', 30);

WITH RECURSIVE tours AS (
    SELECT
        point2 AS last_point,
        ARRAY['a', point2] AS path,
        cost AS total_cost
    FROM graph
    WHERE point1 = 'a'

    UNION ALL

    SELECT
        g.point2 AS last_point,
        array_append(t.path, g.point2) AS path,
        t.total_cost + g.cost AS total_cost
    FROM tours t
    JOIN graph g ON t.last_point = g.point1
    WHERE g.point2 <> ALL(t.path)
),
all_tours AS (
    SELECT
        t.total_cost + g.cost AS total_cost,
        array_append(t.path, 'a') AS tour
    FROM tours t
    JOIN graph g ON t.last_point = g.point1 AND g.point2 = 'a'
    WHERE array_length(t.path, 1) = 4
)
SELECT 
    total_cost,
    tour
FROM all_tours
WHERE total_cost = (SELECT MIN(total_cost) FROM all_tours)
ORDER BY total_cost, tour;
