# E-commerce Sales Analysis (SQL)

**Project type:** Course-guided SQL practice project  
**Database:** MySQL 8+  
**Status:** Portfolio-prepared; execution in a local MySQL instance is still required before treating outputs as independently validated.

## Overview
This project builds a small sample e-commerce database and uses SQL to explore orders, products, customers, order items, and payments. The dataset is included as SQL `CREATE TABLE` and `INSERT` statements, so no separate CSV download is required.

## Business questions covered
1. What is the total amount recorded in the payments table?
2. Which products generate the highest item-level revenue from delivered orders?
3. Which customers have the highest recorded payment totals?
4. Which products have the highest sales quantity?
5. How many orders were cancelled?

## Schema
- `customers` — customer identity, city, and signup date
- `products` — product category, unit price, and stock
- `orders` — customer, date, and order status
- `order_items` — products and quantities per order
- `payments` — payment mode, amount, and payment date

## SQL concepts demonstrated
Database and table creation; primary and foreign keys; data insertion; multi-table joins; SUM and COUNT; GROUP BY; ORDER BY; WHERE.

## Run the project
1. Open MySQL Workbench or another MySQL 8+ client.
2. Open `ecommerce_sales_analysis.sql`.
3. Execute the script from top to bottom.
4. Review the result sets at the end.

The script creates/uses a database named `ecom`. Use a clean local schema if you already have tables with these names.

## Important notes
- Rows are illustrative course-project data, not real company transactions.
- Product revenue is calculated as quantity × product price and filtered to delivered orders; it is not a reconciliation of the separate payments table.
- Customer spend uses recorded payment amounts and only includes orders represented in the payments table.
- This repository copy corrects the revenue sort to use the calculated `revenue` alias. Run locally to validate outputs in your MySQL version.
- This is a course-guided learning project, not client or workplace work.
