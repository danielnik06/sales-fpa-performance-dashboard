# Sales FP&A Performance Dashboard

## Project Overview

This project analyzes retail sales performance using transaction-level sales data. The goal was to clean and model business data, calculate key sales and profitability KPIs, compare actual performance against a monthly budget, and build a Power BI dashboard with practical management recommendations.

The dashboard is designed as a junior analyst-style FP&A report that answers: how is the business performing, where are the main revenue and margin drivers, and what actions should management consider?

## Business Questions

- How did monthly revenue perform against budget?
- Which categories generated the most revenue and gross profit?
- Which categories had the strongest gross margins?
- Which regions and stores drove revenue performance?
- How did discounting affect profitability?
- What recommendations should management consider based on the findings?

## Tools Used

- Python
- Pandas
- SQL
- DuckDB
- Power BI
- Excel
- Git/GitHub

## Dataset

The raw dataset contains four Excel sheets:

- Customers
- Products
- Stores
- Transactions

The cleaned dataset contains 5,000 sales transactions from September 2023 to September 2025. Each transaction was enriched with product, customer, and store details, then used to calculate revenue, cost, profit, margin, and monthly reporting fields.

The original dataset did not include budget targets, so a synthetic monthly budget table was created to support FP&A budget-versus-actual variance analysis.

## Key KPIs

- Total Net Revenue
- Total Gross Profit
- Gross Margin %
- Budget Revenue
- Revenue Variance $
- Revenue Variance %
- Revenue by Category
- Gross Margin by Category
- Revenue by Region and Store
- Discount Impact on Gross Margin

## Dashboard Screenshots

### Executive Overview

![Executive Overview](dashboard/screenshots/Executive%20Overview.png)

### Performance Drivers

![Performance Drivers](dashboard/screenshots/Performance%20Drivers.png)

### Profitability Detail

![Profitability Detail](dashboard/screenshots/Profitability.png)

## Key Findings

- The company generated $14.3M in net revenue and $3.8M in gross profit.
- Overall gross margin was 26.8%.
- Actual revenue missed budget by $243.3K, or 1.7%.
- Electronics generated the highest revenue, while Fashion generated the highest gross profit.
- Groceries had the highest gross margin but the lowest revenue scale.
- East had the highest regional revenue because it had two store locations, while other regions had one store each.
- Higher discount rates were associated with lower gross margin.

## Recommendations

- Review discounting strategy to ensure higher discounts create enough incremental sales volume to offset margin loss.
- Protect and selectively grow high-margin categories such as Groceries while maintaining revenue scale in Electronics and Fashion.
- Evaluate regional performance at the store level instead of assuming regional outperformance is caused only by execution.
- Track monthly budget variance to identify recurring misses and investigate whether they are tied to seasonality, product mix, or pricing.

## Project Structure

```text
sales-fpa-performance-dashboard/
  README.md
  data/
    raw/
      retail_sales_dataset.xlsx
    processed/
      sales_fpa_cleaned.csv
      monthly_budget.csv
  notebooks/
    01_data_cleaning.ipynb
    02_sql_analysis.ipynb
  sql/
    01_monthly_performance.sql
    02_category_performance.sql
    03_top_products_performance.sql
    04_region_performance.sql
    05_store_performance.sql
    06_payment_method.sql
  dashboard/
    sales_fpa_dashboard.pbix
    screenshots/
  report/
    data_dictionary_draft.md
    business_summary.md
```

## Notes

- September 2025 is a partial month because the dataset only includes transactions through September 9, 2025.
- The analysis focuses on gross profit before operating expenses.
- Budget targets were synthetically created for FP&A variance analysis because the original dataset did not include budget data.
