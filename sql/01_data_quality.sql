-- =========================================================
-- E-COMMERCE SALES ANALYSIS
-- 01. DATA QUALITY CHECKS
-- Database: internet_shop
-- Purpose: Identify potential data quality issues
-- =========================================================


-- =========================================================
-- 1. TABLE ROW COUNTS
-- Purpose: Check the number of records in each table
-- =========================================================

SELECT 'customers' AS table_name, COUNT(*) AS row_count
FROM customers

UNION ALL

SELECT 'orders', COUNT(*)
FROM orders

UNION ALL

SELECT 'order_items', COUNT(*)
FROM order_items;


-- =========================================================
-- 2. NULL VALUE CHECKS
-- Purpose: Identify missing values in key fields
-- =========================================================

-- Customers

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS null_customer_id,
    COUNT(*) FILTER (WHERE name IS NULL) AS null_name,
    COUNT(*) FILTER (WHERE email IS NULL) AS null_email,
    COUNT(*) FILTER (WHERE created_at IS NULL) AS null_created_at
FROM customers;


-- Orders

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE order_id IS NULL) AS null_order_id,
    COUNT(*) FILTER (WHERE customer_id IS NULL) AS null_customer_id,
    COUNT(*) FILTER (WHERE order_date IS NULL) AS null_order_date,
    COUNT(*) FILTER (WHERE status IS NULL) AS null_status
FROM orders;


-- Order items

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE item_id IS NULL) AS null_item_id,
    COUNT(*) FILTER (WHERE order_id IS NULL) AS null_order_id,
    COUNT(*) FILTER (WHERE product_name IS NULL) AS null_product_name,
    COUNT(*) FILTER (WHERE quantity IS NULL) AS null_quantity,
    COUNT(*) FILTER (WHERE price IS NULL) AS null_price
FROM order_items;


-- =========================================================
-- 3. DUPLICATE CHECKS
-- Purpose: Identify potentially duplicated records
-- =========================================================

-- Duplicate customer emails (case-insensitive)

SELECT
    LOWER(TRIM(email)) AS normalized_email,
    COUNT(*) AS records_count
FROM customers
WHERE email IS NOT NULL
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1;


-- =========================================================
-- 4. REFERENTIAL INTEGRITY CHECKS
-- Purpose: Identify records without matching parent records
-- =========================================================

-- Orders without matching customers

SELECT
    o.order_id,
    o.customer_id
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;


-- Order items without matching orders

SELECT
    oi.item_id,
    oi.order_id
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;


-- =========================================================
-- 5. ORDER STATUS VALIDATION
-- Purpose: Identify unexpected order statuses
-- =========================================================

SELECT
    status,
    COUNT(*) AS orders_count
FROM orders
GROUP BY status
ORDER BY orders_count DESC;


-- =========================================================
-- 6. DATE VALIDATION
-- Purpose: Check date ranges and potential anomalies
-- =========================================================

-- Customer registration date range

SELECT
    MIN(created_at) AS first_registration,
    MAX(created_at) AS last_registration
FROM customers;


-- Order date range

SELECT
    MIN(order_date) AS first_order,
    MAX(order_date) AS last_order
FROM orders;


-- Orders placed before customer registration

SELECT
    o.order_id,
    o.customer_id,
    o.order_date,
    c.created_at
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_date < c.created_at;


-- =========================================================
-- 7. ORDER ITEM VALIDATION
-- Purpose: Identify potentially invalid quantities and prices
-- =========================================================

-- Non-positive quantities

SELECT *
FROM order_items
WHERE quantity <= 0;


-- Non-positive prices

SELECT *
FROM order_items
WHERE price <= 0;


-- Missing or blank product names

SELECT *
FROM order_items
WHERE product_name IS NULL
   OR TRIM(product_name) = '';


-- =========================================================
-- END OF DATA QUALITY CHECKS
-- =========================================================
