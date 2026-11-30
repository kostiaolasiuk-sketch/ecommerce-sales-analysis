-- =========================================================
-- E-COMMERCE SALES ANALYSIS
-- 02. DATA MODELING
-- Database: internet_shop
-- Purpose: Document relational structure and analytical grain
-- =========================================================


-- =========================================================
-- 1. DATA MODEL OVERVIEW
-- =========================================================

-- customers
--   Primary Key: customer_id
--   Grain: one row per customer
--
-- orders
--   Primary Key: order_id
--   Foreign Key: customer_id -> customers.customer_id
--   Grain: one row per order
--
-- order_items
--   Primary Key: item_id
--   Foreign Key: order_id -> orders.order_id
--   Grain: one row per product line within an order
--
-- Relationships:
--
-- customers (1) -> (M) orders
-- orders    (1) -> (M) order_items
--
-- Analytical data flow:
--
-- customers -> orders -> order_items


-- =========================================================
-- 2. PRIMARY KEY UNIQUENESS VALIDATION
-- Purpose: Verify that primary key fields are unique
-- =========================================================

-- Customers

SELECT
    customer_id,
    COUNT(*) AS records_count
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;


-- Orders

SELECT
    order_id,
    COUNT(*) AS records_count
FROM orders
GROUP BY order_id
HAVING COUNT(*) > 1;


-- Order items

SELECT
    item_id,
    COUNT(*) AS records_count
FROM order_items
GROUP BY item_id
HAVING COUNT(*) > 1;


-- =========================================================
-- 3. RELATIONSHIP ANALYSIS
-- Purpose: Examine relationships between customers and orders
-- =========================================================

-- Number of orders per customer

SELECT
    c.customer_id,
    c.name,
    COUNT(o.order_id) AS orders_count
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.name
ORDER BY orders_count DESC;


-- =========================================================
-- 4. ORDER STRUCTURE ANALYSIS
-- Purpose: Examine the number of product lines per order
-- =========================================================

SELECT
    o.order_id,
    o.status,
    COUNT(oi.item_id) AS order_lines_count,
    SUM(oi.quantity) AS units_in_order
FROM orders o
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY o.order_id, o.status
ORDER BY order_lines_count DESC;


-- =========================================================
-- 5. JOINED DATASET
-- Purpose: Demonstrate how relational tables are combined
-- =========================================================

SELECT
    c.customer_id,
    c.name AS customer_name,
    o.order_id,
    o.order_date,
    o.status,
    oi.item_id,
    oi.product_name,
    oi.quantity,
    oi.price,
    oi.quantity * oi.price AS line_revenue
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN order_items oi
    ON o.order_id = oi.order_id;


-- =========================================================
-- 6. ORDER-LEVEL AGGREGATION
-- Purpose: Calculate order-level metrics from product lines
-- =========================================================

WITH order_totals AS (
    SELECT
        o.order_id,
        o.customer_id,
        o.order_date,
        o.status,
        SUM(oi.quantity * oi.price) AS order_revenue,
        SUM(oi.quantity) AS units_sold
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        o.order_id,
        o.customer_id,
        o.order_date,
        o.status
)

SELECT
    order_id,
    customer_id,
    order_date,
    status,
    order_revenue,
    units_sold
FROM order_totals
ORDER BY order_date;


-- =========================================================
-- 7. CUSTOMER-LEVEL AGGREGATION
-- Purpose: Calculate sales metrics at customer level
-- =========================================================

WITH order_totals AS (
    SELECT
        o.order_id,
        o.customer_id,
        o.status,
        SUM(oi.quantity * oi.price) AS order_revenue
    FROM orders o
    JOIN order_items oi
        ON o.order_id = oi.order_id
    GROUP BY
        o.order_id,
        o.customer_id,
        o.status
)

SELECT
    c.customer_id,
    c.name,
    COUNT(ot.order_id) AS orders_count,
    SUM(ot.order_revenue) AS total_revenue
FROM customers c
LEFT JOIN order_totals ot
    ON c.customer_id = ot.customer_id
   AND ot.status IN ('paid', 'shipped')
GROUP BY c.customer_id, c.name
ORDER BY total_revenue DESC NULLS LAST;


-- =========================================================
-- END OF DATA MODELING
-- =========================================================
