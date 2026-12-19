SELECT amount
FROM (
    SELECT
        amount,
        DENSE_RANK() OVER (ORDER BY amount DESC) AS rnk
    FROM cloud_costs
    WHERE amount IS NOT NULL
) AS ranked
WHERE rnk = 2 LIMIT 1;
