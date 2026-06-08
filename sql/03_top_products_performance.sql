/*
Top products
Question: Which products are strongest by revenue, quantity sold, and profit?
*/

SELECT
    ProductID,
    ProductName,
    Category,

    SUM("Net Revenue") AS total_net_revenue,
    SUM("Gross Profit") AS total_gross_profit,
    SUM(Quantity) AS total_quantity_sold,
    MEAN("Gross Margin %") AS average_gross_margin,
    COUNT(TransactionID) AS transaction_count

FROM
    read_csv_auto('../data/processed/sales_fpa_cleaned.csv')

GROUP BY
    ProductID,
    ProductName,
    Category

ORDER BY
    total_net_revenue DESC

LIMIT 10;

