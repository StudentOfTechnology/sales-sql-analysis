-- ============================================
-- Sales Performance Analysis Project
-- Author: Salman Mohiuddin
-- ============================================

-- 1. Business Summary
SELECT
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(order_id) AS total_orders,
    ROUND(AVG(discount), 2) AS avg_discount
FROM sales_data;

-- 2. Regional Performance
WITH region_performance AS (
    SELECT
        region,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit,
        COUNT(order_id) AS total_orders,
        ROUND(AVG(discount), 2) AS avg_discount
    FROM sales_data
    GROUP BY region
)
SELECT *
FROM region_performance
ORDER BY total_sales DESC;

-- 3. Customer Segmentation
WITH customer_summary AS (
    SELECT
        customer_id,
        customer_name,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit,
        COUNT(order_id) AS total_orders
    FROM sales_data
    GROUP BY customer_id, customer_name
)
SELECT
    customer_id,
    customer_name,
    total_sales,
    total_profit,
    total_orders,
    CASE
        WHEN total_sales >= 5000 THEN 'High Value'
        WHEN total_sales >= 2000 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS customer_segment
FROM customer_summary
ORDER BY total_sales DESC;

-- 4. Discount Impact Analysis
WITH discount_analysis AS (
    SELECT
        CASE
            WHEN discount = 0 THEN 'No Discount'
            WHEN discount > 0 AND discount <= 0.10 THEN 'Low Discount'
            WHEN discount > 0.10 AND discount <= 0.20 THEN 'Medium Discount'
            ELSE 'High Discount'
        END AS discount_band,
        COUNT(*) AS order_count,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit,
        ROUND(AVG(profit), 2) AS avg_profit
    FROM sales_data
    GROUP BY
        CASE
            WHEN discount = 0 THEN 'No Discount'
            WHEN discount > 0 AND discount <= 0.10 THEN 'Low Discount'
            WHEN discount > 0.10 AND discount <= 0.20 THEN 'Medium Discount'
            ELSE 'High Discount'
        END
)
SELECT *
FROM discount_analysis
ORDER BY total_sales DESC;

-- 5. Loss-Making Orders
SELECT
    order_id,
    order_date,
    customer_name,
    region,
    category,
    sub_category,
    sales,
    discount,
    profit
FROM sales_data
WHERE profit < 0
ORDER BY profit ASC;