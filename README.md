# elevate-labs-task3-sql-data-analysis
SQL for Data Analysis on E-Commerce Dataset - Elevate Labs Internship Task 3
# Task 3: SQL for Data Analysis — E-Commerce Database

## Objective
Use SQL queries, views, and indexes to extract, join, aggregate, and analyze structured e-commerce data[cite: 4].

## Tools & Database
- **Tool:** MySQL / MySQL Workbench[cite: 4, 7]
- **Database & Tables:** `ecommerce_sql_database` (`customers`, `products`, `orders`)[cite: 6]

## What I Built & Tested
- **Filtering, Grouping & Sorting (`SELECT`, `WHERE`, `GROUP BY`, `ORDER BY`):** Summarized order metrics across segments, regions, categories, and payment methods[cite: 4, 6].
- **Joins (`INNER JOIN`, `LEFT JOIN`, `RIGHT JOIN`):** Joined `orders`, `customers`, and `products` to analyze order details and identify customers without orders[cite: 4, 6].
- **Subqueries:** Compared customer or product metrics against overall averages[cite: 4].
- **Aggregates & ARPU (`SUM`, `AVG`):** Calculated total revenue, total profit, average order value, and Average Revenue Per User (ARPU)[cite: 4, 5].
- **Views (`CREATE VIEW`):** Created reusable analytical views for reporting[cite: 4, 5].
- **Indexes (`CREATE INDEX`):** Added indexes on key lookup/filter columns to optimize query performance[cite: 4, 5].

## Deliverables in This Repository
- SQL script file (`sql.sql` / database setup script)[cite: 4, 9]
- E-commerce dataset files (`setup_ecommerce_db.sql` / `customers.csv`, `products.csv`, `orders.csv`)[cite: 4, 5, 6]
- MySQL Workbench query and output screenshots[cite: 4, 7]
