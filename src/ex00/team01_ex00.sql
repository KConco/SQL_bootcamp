WITH latest_rates AS (
    SELECT
        id,
        name,
        rate_to_usd
    FROM (
        SELECT
            id,
            name,
            rate_to_usd,
            ROW_NUMBER() OVER (PARTITION BY id ORDER BY updated DESC) as rn
        FROM currency
    ) as ranked_currency
    WHERE rn = 1
),
aggregated_balances AS (
    SELECT
        user_id,
        type,
        currency_id,
        SUM(money) as volume
    FROM balance
    GROUP BY user_id, type, currency_id
)
SELECT
    COALESCE(u.name, 'not defined') AS name,
    COALESCE(u.lastname, 'not defined') AS lastname,
    b.type,
    b.volume,
    COALESCE(lr.name, 'not defined') AS currency_name,
    COALESCE(lr.rate_to_usd, 1) AS last_rate_to_usd,
    b.volume * COALESCE(lr.rate_to_usd, 1) AS total_volume_in_usd
FROM
    aggregated_balances AS b
    LEFT JOIN "user" AS u ON b.user_id = u.id
    LEFT JOIN latest_rates AS lr ON b.currency_id = lr.id
ORDER BY
    name DESC,
    lastname ASC,
    type ASC;
