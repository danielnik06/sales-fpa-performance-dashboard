/*
Payment method breakdown
Question: Which payment methods are most common or most valuable?
*/

SELECT
    PaymentMethod,
    SUM("Net Revenue") AS total_net_revenue,
    SUM("Gross Profit") AS total_gross_profit,
    COUNT(TransactionID) AS transaction_count,
    SUM("Net Revenue") / COUNT(TransactionID) AS average_transaction_value

FROM
    read_csv_auto('../data/processed/sales_fpa_cleaned.csv')

GROUP BY
    PaymentMethod

ORDER BY
    total_net_revenue DESC;