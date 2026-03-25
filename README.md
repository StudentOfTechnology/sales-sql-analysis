# Sales Performance Analysis (SQL Project)

## Overview
This project analyzes a retail sales dataset using SQL to uncover business insights related to sales, profitability, customer behavior, and discount impact.

## Dataset
- 500 rows of sales data
- Includes orders, customers, regions, categories, sales, discount, and profit

## Tools Used
- PostgreSQL (pgAdmin)
- SQL

## Key Analysis

### 1. Business Summary
Provides an overview of total sales, total profit, number of orders, and average discount.

![Business Summary](screenshots/01_business_summary.png)

---

### 2. Regional Performance
This query uses a CTE to summarize sales performance by region. It helps compare total sales, total profit, total orders, and average discount across regions.

![Regional Performance](screenshots/02_region_performance.png)

### 3. Customer Segmentation
This query uses a CTE and CASE statement to classify customers into High, Medium, and Low value segments based on total sales. This type of segmentation is commonly used for targeted marketing and customer retention strategies.

![Customer Segmentation](screenshots/03_customer_segmentation.png)

**Insight:** A small percentage of customers contribute to a large portion of total sales, highlighting the importance of identifying and retaining high-value customers.

### 4. Discount Impact Analysis
This query analyzes how different discount levels affect sales and profitability using a CTE and CASE statement.

![Discount Analysis](screenshots/04_discount_analysis.png)

**Insight:** Higher discounts tend to reduce average profit, indicating that aggressive discounting strategies may negatively impact overall profitability.

### 5. Loss-Making Orders
This query identifies orders with negative profit to highlight transactions that may require pricing, discount, or cost review.

![Loss-Making Orders](screenshots/05_loss_orders.png)

**Insight:** Some transactions generated negative profit, suggesting that deep discounts or low-margin products can hurt business performance.

## SQL Skills Demonstrated
- SELECT
- WHERE
- GROUP BY
- ORDER BY
- Aggregate functions
- Common Table Expressions (CTEs)
- CASE statements

## Project Files
- `data/sales_dataset_500_rows.csv` — raw dataset
- `sql/sales_analysis.sql` — SQL queries
- `screenshots/` — query result screenshots
- `README.md` — project documentation

## Business Takeaways
- Sales and profit varied by region
- Customer segmentation helped identify high-value customers
- Higher discounts often reduced profitability
- Some transactions resulted in losses and may need pricing review

## Author
Salman Mohiuddin
