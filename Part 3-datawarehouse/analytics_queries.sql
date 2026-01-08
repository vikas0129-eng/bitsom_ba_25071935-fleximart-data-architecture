-- Query 1: Monthly Sales Drill-Down
-- Business Scenario: "The CEO wants to see sales performance broken down by time periods. Start with yearly total, then quarterly, then monthly sales for 2024."
-- Demonstrates: Drill-down from Year to Quarter to Month

SELECT
    dd.year,
    dd.quarter,
    dd.month_name AS month_name,
    SUM(fs.total_amount)      AS total_sales,
    SUM(fs.quantity_sold)     AS total_quantity
FROM fact_sales fs
JOIN dim_date dd
    ON fs.date_key = dd.date_key
WHERE dd.year = 2024
GROUP BY
    dd.year,
    dd.quarter,
    dd.month,
    dd.month_name
ORDER BY
    dd.year,
    dd.quarter,
    dd.month;
    
-- Query 2: Top 10 Products by Revenue
-- Business Scenario: "The product manager needs to identify top-performing products. Show the top 10 products by revenue, along with their category, total units sold, and revenue contribution percentage."
-- Includes: Revenue percentage calculation
    
    WITH product_revenue AS (
    SELECT
        fs.product_key,
        dp.product_name,
        dp.category,
        SUM(fs.quantity_sold)    AS units_sold,
        SUM(fs.total_amount)     AS revenue
    FROM fact_sales fs
    JOIN dim_product dp
        ON fs.product_key = dp.product_key
    GROUP BY
        fs.product_key,
        dp.product_name,
        dp.category
),
with_percentage AS (
    SELECT
        product_name,
        category,
        units_sold,
        revenue,
        -- percentage of total revenue across all products
        (revenue * 100.0) / SUM(revenue) OVER () AS revenue_percentage
    FROM product_revenue
)
SELECT
    product_name,
    category,
    units_sold,
    revenue,
    ROUND(revenue_percentage, 2) AS revenue_percentage
FROM with_percentage
ORDER BY
    revenue DESC
LIMIT 10;

-- Query 3: Customer Segmentation
-- Business Scenario: "Marketing wants to target high-value customers. Segment customers into 'High Value' (>₹50,000 spent), 'Medium Value' (₹20,000-₹50,000), and 'Low Value' (<₹20,000). Show count of customers and total revenue in each segment."
-- Segments: High/Medium/Low value customers

WITH customer_spend AS (
    SELECT
        fs.customer_key,
        SUM(fs.total_amount) AS total_spent
    FROM fact_sales fs
    GROUP BY fs.customer_key
),
segmented AS (
    SELECT
        CASE
            WHEN total_spent > 50000 THEN 'High Value'
            WHEN total_spent BETWEEN 20000 AND 50000 THEN 'Medium Value'
            ELSE 'Low Value'
        END AS customer_segment,
        total_spent
    FROM customer_spend
)
SELECT
    customer_segment,
    COUNT(*) AS customer_count,
    SUM(total_spent) AS total_revenue,
    AVG(total_spent) AS avg_revenue_per_customer
FROM segmented
GROUP BY customer_segment
ORDER BY
    CASE customer_segment
        WHEN 'High Value' THEN 1
        WHEN 'Medium Value' THEN 2
        ELSE 3
    END;



-- For my reference just to check customer wise spend
SELECT
    fs.customer_key,
    dc.customer_name,
    dc.city,
    dc.state,
    SUM(fs.total_amount) AS total_spent
FROM fact_sales fs
JOIN dim_customer dc
    ON fs.customer_key = dc.customer_key
GROUP BY
    fs.customer_key,
    dc.customer_name,
    dc.city,
    dc.state
ORDER BY
    total_spent DESC;
