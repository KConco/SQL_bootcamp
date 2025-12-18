WITH currency_rates AS (
    SELECT
        b.user_id,
        b.money,
        b.updated,
        (SELECT name FROM currency WHERE id = b.currency_id LIMIT 1) AS currency_name,
        COALESCE(
            (
                SELECT rate_to_usd
                FROM currency c
                WHERE c.id = b.currency_id AND c.updated <= b.updated
                ORDER BY c.updated DESC
                LIMIT 1
            ),
            (
                SELECT rate_to_usd
                FROM currency c
                WHERE c.id = b.currency_id AND c.updated > b.updated
                ORDER BY c.updated ASC
                LIMIT 1
            )
        ) AS rate_to_use
    FROM
        balance b
    WHERE EXISTS (SELECT 1 FROM currency c WHERE c.id = b.currency_id)
)
SELECT
    COALESCE(u.name, 'not defined') AS name,
    COALESCE(u.lastname, 'not defined') AS lastname,
    cr.currency_name,
    cr.money * cr.rate_to_use AS currency_in_usd
FROM
    currency_rates cr
LEFT JOIN
    "user" u ON cr.user_id = u.id
ORDER BY
    name DESC,
    lastname ASC,
    currency_name ASC;