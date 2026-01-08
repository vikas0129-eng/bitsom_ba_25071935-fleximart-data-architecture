use fleximart;
-- Query 1: Customer Purchase History
# Business Question: "Show monthly sales trends for the year 2024. For each month, display the month name, total number of orders, total revenue, and the running total of revenue (cumulative revenue from January to that month)."
-- Expected to return customers with 2+ orders and >5000 spent

SELECT
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    c.email,
    COUNT(DISTINCT o.order_id)            AS total_orders,
    SUM(oi.quantity * oi.unit_price)      AS total_spent
FROM customers      AS c
JOIN orders         AS o  ON c.customer_id = o.customer_id
JOIN order_items    AS oi ON o.order_id   = oi.order_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email
HAVING
    COUNT(DISTINCT o.order_id) >= 2       -- at least 2 orders
    AND SUM(oi.quantity * oi.unit_price) > 5000  -- spent > ₹5,000
ORDER BY
    total_spent DESC;

-- Query 2: Product Sales Analysis
-- Business Question: "For each product category, show the category name, number of different products sold, total quantity sold, and total revenue generated. Only include categories that have generated more than ₹10,000 in revenue. Order by total revenue descending."
-- Expected to return categories with >10000 revenue

SELECT
    p.category                                 AS category,
    COUNT(DISTINCT p.product_id)               AS num_products,
    SUM(oi.quantity)                           AS total_quantity_sold,
    SUM(oi.quantity * oi.unit_price)           AS total_revenue
FROM products AS p
JOIN order_items AS oi
    ON p.product_id = oi.product_id
GROUP BY
    p.category
HAVING
    SUM(oi.quantity * oi.unit_price) > 10000   -- revenue > ₹10,000
ORDER BY
    total_revenue DESC;
    
    -- Query 3: Monthly Sales Trend
-- Business Question: "Show monthly sales trends for the year 2024. For each month, display the month name, total number of orders, total revenue, and the running total of revenue (cumulative revenue from January to that month)."
-- Expected to show monthly and cumulative revenue

WITH monthly_sales AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m')          AS month_key,
        DATE_FORMAT(order_date, '%M')            AS month_name,
        COUNT(DISTINCT order_id)                 AS total_orders,
        SUM(total_amount)                        AS monthly_revenue
    FROM orders
    WHERE YEAR(order_date) = 2024
    GROUP BY
        DATE_FORMAT(order_date, '%Y-%m'),
        DATE_FORMAT(order_date, '%M')
)
SELECT
    month_name,
    total_orders,
    monthly_revenue,
    SUM(monthly_revenue) OVER (
        ORDER BY month_key
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_revenue
FROM monthly_sales
ORDER BY
    month_key;

