SELECT
    transaction_id,
    user_id,
    product_id,
    quantity,
    total_amount,
    transaction_date,
    SUM(total_amount) OVER (
        PARTITION BY user_id
        ORDER BY transaction_date
        RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS net_spend_to_date
FROM transactions
ORDER BY user_id, transaction_date, transaction_id;
