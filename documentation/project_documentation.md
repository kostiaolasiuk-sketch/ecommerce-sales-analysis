# Project Documentation — E-commerce Sales Analysis

## 1. Project Background

This project focuses on analyzing sales data from a fictional e-commerce business using PostgreSQL and Looker Studio.

The project was designed to simulate a practical data analyst workflow, starting with data validation and relational data exploration, followed by business metric calculations and dashboard development.

The primary objective is to transform raw transactional data into structured analytical information that can support sales performance monitoring and business decision-making.

## 2. Business Problem

The business requires a structured overview of its sales performance to better understand revenue trends, order activity and customer purchasing behavior.

The analysis aims to address the following questions:

- How much revenue does the business generate?
- How does sales performance change over time?
- How many orders are placed and how many units are sold?
- What is the average order value?
- Which products and customers contribute most to revenue?
- What proportion of orders are cancelled?

## 3. Dataset Description

The dataset consists of three relational tables:

### Customers

Contains customer-level information.

- `customer_id` — unique customer identifier
- `name` — customer name
- `email` — customer email
- `created_at` — customer registration date

### Orders

Contains order-level information.

- `order_id` — unique order identifier
- `customer_id` — customer identifier
- `order_date` — order date
- `status` — order status

### Order Items

Contains product-level information associated with individual orders.

- `item_id` — unique product line identifier
- `order_id` — associated order identifier
- `product_name` — product name
- `quantity` — quantity purchased
- `price` — unit price

## 4. Data Quality Analysis

Data quality validation was performed before conducting the business analysis.

The checks included:

- Identifying missing values.
- Checking duplicate identifiers.
- Validating primary key uniqueness.
- Checking referential integrity between tables.
- Reviewing date consistency.
- Validating order statuses.
- Identifying potentially invalid quantities and prices.

The purpose of these checks was to identify data inconsistencies that could affect analytical results.

## 5. Data Modeling

The dataset follows a relational structure consisting of three tables.

### Relationships

- `customers.customer_id` → `orders.customer_id`
- `orders.order_id` → `order_items.order_id`

The customer table represents the customer entity, the orders table represents transactional orders, and the order_items table provides product-level transaction details.

JOIN operations were used to combine data from these tables for analytical purposes.

### Data Granularity

- Customers — one record per customer.
- Orders — one record per order.
- Order Items — one record per product line within an order.

Understanding data granularity is essential for avoiding duplicate counting and incorrect aggregation of revenue and order metrics.

## 6. Business Metrics

The following metrics were used to evaluate sales performance.

### Total Revenue

Calculated as the sum of product line revenue:

`quantity × price`

Revenue calculations exclude cancelled orders and include orders with statuses `paid` and `shipped`.

### Orders Count

The number of distinct orders with statuses `paid` and `shipped`.

### Units Sold

The total quantity of products sold across eligible orders.

### Average Order Value (AOV)

Calculated as total revenue divided by the number of eligible orders.

`AOV = Total Revenue / Orders Count`

### Cancellation Rate

Calculated as the proportion of cancelled orders relative to the total number of orders.

`Cancellation Rate = Cancelled Orders / Total Orders`

## 7. SQL Analysis

SQL was used to perform data validation, data exploration, aggregation and business metric calculations.

The analytical work included:

- Filtering transactional records.
- Joining relational tables.
- Aggregating sales data.
- Analyzing customer purchasing activity.
- Evaluating product-level revenue.
- Calculating business KPIs.
- Analyzing monthly performance.
- Preparing a dataset for BI visualization.

## 8. BI Data Preparation

A PostgreSQL View named `v_monthly_sales` was created to aggregate sales performance at monthly level.

The view contains the following metrics:

- `month`
- `orders_count`
- `units_sold`
- `total_revenue`
- `average_order_value`

The View was designed to provide a structured dataset for reporting and dashboard development.

## 9. Dashboard Development

The dashboard was developed using Looker Studio and connected to the PostgreSQL data source hosted in Neon.

The dashboard includes:

- Total Revenue
- Orders Count
- Units Sold
- Average Order Value
- Monthly Revenue Trend
- Monthly Orders Trend
- Monthly AOV Trend
- Date Range Control

The dashboard enables users to monitor sales performance across different reporting periods.

## 10. Project Limitations

- The dataset is synthetic.
- Product categories are not available.
- Returns and refunds are not included.
- Additional operational costs are not available.
- Marketing attribution data is not available.
- The analysis does not include profit margin calculations.

These limitations restrict the analysis to sales performance rather than full profitability or marketing performance evaluation.

## 11. Conclusion

This project demonstrates an end-to-end analytical workflow involving data quality validation, relational data analysis, SQL business metric calculations, BI data preparation and dashboard development.

The project combines SQL and business-oriented analysis to transform transactional data into a structured reporting solution.
