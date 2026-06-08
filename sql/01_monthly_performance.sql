/* 
Monthly revenue and profit trend
Question: How did Net Revenue and Gross Profit change by month?
*/

SELECT
    month,
    SUM("Net Revenue") AS total_net_revenue,
    SUM("Gross Profit") AS total_gross_profit,
    COUNT(TransactionID) AS transaction_count

FROM
    read_csv_auto('../data/processed/sales_fpa_cleaned.csv')

GROUP BY
    month

ORDER BY
    month;
