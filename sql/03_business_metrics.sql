-- =========================================================
-- E-COMMERCE SALES ANALYSIS
-- 03. BUSINESS METRICS
-- Database: internet_shop
-- Purpose: Calculate key business performance indicators
-- =========================================================


-- =========================================================
-- 1. OVERALL SALES PERFORMANCE
-- Purpose: Calculate the main sales KPIs
-- =========================================================

SELECT
    COUNT(DISTINCT o.order_id) AS orders_count,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.price) AS total_revenue,
    SUM(oi.quantity * oi.price)
        / NULLIF(COUNT(DISTINCT o.order_id), 0) AS average_order_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status IN ('paid', 'shipped');


-- =========================================================
-- 2. MONTHLY SALES PERFORMANCE
-- Purpose: Analyze sales trends over time
-- =========================================================

SELECT
    DATE_TRUNC('month', o.order_date) AS month,
    COUNT(DISTINCT o.order_id) AS orders_count,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.price) AS total_revenue,
    SUM(oi.quantity * oi.price)
        / NULLIF(COUNT(DISTINCT o.order_id), 0) AS average_order_value
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status IN ('paid', 'shipped')
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY month;


-- =========================================================
-- 3. SALES BY ORDER STATUS
-- Purpose: Compare the distribution of order statuses
-- =========================================================

SELECT
    o.status,
    COUNT(DISTINCT o.order_id) AS orders_count,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.price) AS order_value
FROM orders o
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.status
ORDER BY orders_count DESC;


-- =========================================================
-- 4. CANCELLED ORDERS ANALYSIS
-- Purpose: Evaluate cancelled orders and their share
-- =========================================================

WITH order_status_summary AS (
    SELECT
        status,
        COUNT(*) AS orders_count
    FROM orders
    GROUP BY status
)

SELECT
    SUM(orders_count) AS total_orders,
    SUM(orders_count) FILTER (
        WHERE status = 'cancelled'
    ) AS cancelled_orders,
    ROUND(
        100.0 * SUM(orders_count) FILTER (
            WHERE status = 'cancelled'
        ) / NULLIF(SUM(orders_count), 0),
        2
    ) AS cancellation_rate_pct
FROM order_status_summary;


-- =========================================================
-- 5. TOP PRODUCTS BY REVENUE
-- Purpose: Identify the products generating the most revenue
-- =========================================================

SELECT
    oi.product_name,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.price) AS total_revenue
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status IN ('paid', 'shipped')
GROUP BY oi.product_name
ORDER BY total_revenue DESC
LIMIT 10;


-- =========================================================
-- 6. TOP CUSTOMERS BY REVENUE
-- Purpose: Identify the highest-value customers
-- =========================================================

SELECT
    c.customer_id,
    c.name,
    COUNT(DISTINCT o.order_id) AS orders_count,
    SUM(oi.quantity * oi.price) AS total_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status IN ('paid', 'shipped')
GROUP BY c.customer_id, c.name
ORDER BY total_revenue DESC
LIMIT 10;


-- =========================================================
-- 7. REVENUE BY CUSTOMER
-- Purpose: Analyze customer-level spending
-- =========================================================

SELECT
    c.customer_id,
    c.name,
    COUNT(DISTINCT o.order_id) AS orders_count,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.price) AS total_revenue,
    SUM(oi.quantity * oi.price)
        / NULLIF(COUNT(DISTINCT o.order_id), 0) AS average_order_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status IN ('paid', 'shipped')
GROUP BY c.customer_id, c.name
ORDER BY total_revenue DESC;


-- =========================================================
-- 8. MONTH-OVER-MONTH REVENUE CHANGE
-- Purpose: Calculate revenue growth or decline over time
-- =========================================================

WITH monthly_revenue AS (
    SELECT
        DATE_TRUNC('month', o.order_date) AS month,
        SUM(oi.quantity * oi.price) AS total_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    WHERE o.status IN ('paid', 'shipped')
    GROUP BY DATE_TRUNC('month', o.order_date)
),

revenue_comparison AS (
    SELECT
        month,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY month
        ) AS previous_month_revenue
    FROM monthly_revenue
)

SELECT
    month,
    total_revenue,
    previous_month_revenue,
    total_revenue - previous_month_revenue AS revenue_change,
    ROUND(
        100.0 * (total_revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0),
        2
    ) AS revenue_change_pct
FROM revenue_comparison
ORDER BY month;


-- =========================================================
-- 9. SALES BY PRODUCT
-- Purpose: Analyze sales volume and revenue per product
-- =========================================================

SELECT
    oi.product_name,
    SUM(oi.quantity) AS units_sold,
    COUNT(DISTINCT o.order_id) AS orders_count,
    SUM(oi.quantity * oi.price) AS total_revenue,
    SUM(oi.quantity * oi.price)
        / NULLIF(SUM(oi.quantity), 0) AS average_selling_price
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
WHERE o.status IN ('paid', 'shipped')
GROUP BY oi.product_name
ORDER BY units_sold DESC;


-- =========================================================
-- END OF BUSINESS METRICS
-- =========================================================
