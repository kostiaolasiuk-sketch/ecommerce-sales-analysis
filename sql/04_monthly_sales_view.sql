-- =========================================================
-- E-COMMERCE SALES ANALYSIS
-- 04. MONTHLY SALES VIEW
-- Database: internet_shop
-- Purpose: Prepare aggregated sales data for BI reporting
-- View: v_monthly_sales
-- =========================================================


-- =========================================================
-- 1. CREATE MONTHLY SALES VIEW
-- Grain: One row per month
-- =========================================================

CREATE OR REPLACE VIEW v_monthly_sales AS

SELECT
    DATE_TRUNC('month', o.order_date)::date AS month,
    COUNT(DISTINCT o.order_id) AS orders_count,
    SUM(oi.quantity) AS units_sold,
    SUM(oi.quantity * oi.price) AS total_revenue,
    SUM(oi.quantity * oi.price)
        / NULLIF(COUNT(DISTINCT o.order_id), 0) AS average_order_value

FROM orders o

JOIN order_items oi
    ON o.order_id = oi.order_id

WHERE o.status IN ('paid', 'shipped')

GROUP BY DATE_TRUNC('month', o.order_date);


-- =========================================================
-- 2. VALIDATE THE VIEW
-- Purpose: Check the resulting monthly dataset
-- =========================================================

SELECT *
FROM v_monthly_sales
ORDER BY month;


-- =========================================================
-- 3. VALIDATE MONTHLY METRICS
-- Purpose: Review aggregated metrics
-- =========================================================

SELECT
    SUM(orders_count) AS total_orders,
    SUM(units_sold) AS total_units_sold,
    SUM(total_revenue) AS total_revenue,
    SUM(total_revenue)
        / NULLIF(SUM(orders_count), 0) AS overall_average_order_value
FROM v_monthly_sales;


-- =========================================================
-- 4. VALIDATE MONTHLY DATA GRAIN
-- Purpose: Verify that each month appears only once
-- =========================================================

SELECT
    month,
    COUNT(*) AS records_count
FROM v_monthly_sales
GROUP BY month
HAVING COUNT(*) > 1;


-- =========================================================
-- END OF MONTHLY SALES VIEW
-- =========================================================
