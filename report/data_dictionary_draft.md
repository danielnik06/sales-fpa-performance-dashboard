# Data Dictionary Draft


## Tab: Customers

Each row represents: Customer Details

Columns:
- Customer ID
- First Name
- Last Name
- Gender
- BirthDate
- City
- JoinDate

Notes:
All cells valid

## Tab: Products

Each row represents: Product Details

Columns:
- ProductID
- ProductName
- Category
- SubCategory
- UnitPrice
- CostPrice

Notes:
All cells valid

## Tab: Stores

Each row represents: Store Details

Columns:
- StoreID
- StoreName
- City
- Region

Notes: 
All cells valid

## Tab: Transactions

Each row represents: Each Transaction Details

Columns:
- TransactionID
- Date
- CustomerID
- ProductID
- StoreID
- Quantity
- Discount
- PaymentMethod

Notes:
All cells valid

## Cleaned Dataset: sales_fpa_cleaned.csv

- File Location: data/processed/sales_fpa_cleaned.csv
- Row Count: 5000
- Column Count: 29
- Grain: One row represents one sales transaction
- Date Range: September 2023 to September 2025

## New columns created:

| Column Name | Meaning |
| --- | --- |
| Store City | City where the store is located |
| Customer City | City where the customer lives |
| Gross Revenue | Sales before discounts; Quantity x UnitPrice |
| Discount Amount | Dollar value of discount applied; Gross Revenue x Discount |
| Net Revenue | Revenue after discount; Gross Revenue - Discount Amount |
| Total Cost | Cost of goods sold; Quantity x CostPrice |
| Gross Profit | Profit before operating expenses; Net Revenue - Total Cost |
| Gross Margin % | Gross Profit as a share of Net Revenue |
| Month | Transaction date converted to year-month for monthly analysis |

When merging the Stores and Customers tables, pandas automatically generated City_x and City_y to remove duplicate names.
City_x and City_y were renamed for clarity and removed from final dataset.

## Synthetic Budget Dataset: monthly_budget.csv

- File Location: data/processed/monthly_budget.csv
- Row Count: 25
- Grain: One row represents one month
- Date Range: September 2023 to September 2025
- Purpose: Created to support FP&A budget-versus-actual variance analysis.

Columns:
- Month
- Budget Revenue
- Budget Gross Profit
- Budget Gross Margin %

Notes:
The original dataset did not include budget targets. This synthetic budget table was created using monthly actual performance with simple target adjustments so the dashboard can compare actual revenue and gross profit against plan.
