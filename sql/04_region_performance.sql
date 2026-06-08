/*
regional performance
Question: Which regions perform best?
*/

SELECT
    region,
    SUM("Net Revenue") AS total_net_revenue,
    SUM("Gross Profit") AS total_gross_profit,
    SUM(Quantity) AS total_quantity_sold,
    MEAN("Gross Margin %") AS average_gross_margin,
    COUNT(TransactionID) AS transaction_count

FROM
    read_csv_auto('../data/processed/sales_fpa_cleaned.csv')

GROUP BY
    region

ORDER BY
    total_net_revenue DESC;
