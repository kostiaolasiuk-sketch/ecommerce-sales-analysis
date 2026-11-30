
# E-commerce Sales Analysis

SQL & BI Portfolio Project | PostgreSQL | Looker Studio

---

## Project Overview

This project analyzes e-commerce sales performance using PostgreSQL and Looker Studio.

The objective is to transform transactional data into meaningful business insights by performing data quality checks, relational data analysis, business metric calculations, and sales performance visualization.

The project demonstrates an end-to-end analytical workflow, from data validation and SQL analysis to dashboard development.

---

## Dashboard Preview

![E-commerce Sales Dashboard](dashboard/dashboard_screenshot.png)

[Open Interactive Dashboard]([INSERT_YOUR_LOOKER_STUDIO_LINK_HERE](https://datastudio.google.com/reporting/2fe1d940-1400-4855-8527-372559db175e))

---

## Business Objectives

- Analyze overall sales performance.
- Monitor monthly revenue and order trends.
- Evaluate average order value.
- Identify top-performing products and customers.
- Analyze order status distribution and cancellation rate.
- Prepare a structured dataset for BI reporting.

---

## Tools & Technologies

| Technology | Purpose |
|---|---|
| PostgreSQL | Data storage and SQL analysis |
| SQL | Data validation, transformations and business metrics |
| Neon | Cloud PostgreSQL hosting |
| Looker Studio | BI dashboard and data visualization |
| GitHub | Project documentation and version control |

---

## Data Model

The project uses three relational tables:

- `customers` — customer information
- `orders` — order details and status
- `order_items` — product-level transaction data

### Relationships

- One customer can have multiple orders.
- One order can contain multiple product lines.

---

## Analytical Workflow

### 1. Data Quality Analysis

Performed data quality checks to identify potential issues:

- Missing values
- Duplicate records
- Primary key uniqueness
- Referential integrity
- Date consistency
- Order status validation
- Quantity and price validation

### 2. Data Modeling

Analyzed table relationships and data granularity.

Used JOIN operations and aggregations to combine transactional data at customer, order and product levels.

### 3. Business Metrics

Calculated key business performance indicators:

- Total Revenue
- Orders Count
- Units Sold
- Average Order Value (AOV)
- Cancellation Rate
- Month-over-Month Revenue Change
- Revenue by Product
- Revenue by Customer

### 4. BI Data Preparation

Created a SQL View `v_monthly_sales` to aggregate sales data at monthly level.

The view serves as the primary data source for the Looker Studio dashboard.

### 5. Dashboard Development

Developed an interactive Looker Studio dashboard featuring:

- KPI Scorecards
- Monthly Revenue Trend
- Monthly Orders Trend
- Monthly AOV Trend
- Date Range Control

---

## SQL Files

| File | Description |
|---|---|
| `01_data_quality.sql` | Data quality validation and anomaly checks |
| `02_data_modeling.sql` | Relational structure, relationships and data grain |
| `03_business_metrics.sql` | Business KPIs and sales analysis |
| `04_monthly_sales_view.sql` | Monthly sales aggregation and BI View |

---

## Key Metrics

| Metric | Definition |
|---|---|
| Total Revenue | Sum of product line values in paid and shipped orders |
| Orders Count | Number of distinct paid and shipped orders |
| Units Sold | Total quantity of products sold |
| Average Order Value | Revenue divided by the number of orders |
| Cancellation Rate | Cancelled orders as a share of all orders |
| Revenue Change | Month-over-month revenue change |

---

## Limitations

- The dataset is synthetic and intended for portfolio demonstration.
- Product categories are not available.
- Returns and refunds are not represented.
- Revenue does not account for returns, refunds or additional costs.
- Marketing and profitability data are not available.

---

## Project Structure

```text
ecommerce-sales-analysis/
│
├── README.md
│
├── sql/
│   ├── 01_data_quality.sql
│   ├── 02_data_modeling.sql
│   ├── 03_business_metrics.sql
│   └── 04_monthly_sales_view.sql
│
├── dashboard/
│   ├── dashboard_screenshot.png
│   └── dashboard_link.md
│
└── documentation/
    └── project_documentation.md
