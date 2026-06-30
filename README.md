# SQL Case Study — E-Commerce Sales Database

**Author:** Vaishnavi Kelkar

## Overview
A mini e-commerce database designed to practice and demonstrate SQL skills including joins, aggregations, subqueries, and window functions — core skills required for Data Analyst roles.

## Schema
- **customers** — customer_id, customer_name, city, signup_date
- **products** — product_id, product_name, category, price
- **orders** — order_id, customer_id, order_date
- **order_items** — order_item_id, order_id, product_id, quantity

## Files
- `01_schema_and_data.sql` — table creation and sample data (5 customers, 5 products, 7 orders, 9 order items)
- `02_queries.sql` — 6 analytical queries covering joins, aggregation, window functions, and subqueries

## Sample Query Outputs

**Revenue per city:**
| city | total_orders | total_revenue |
|---|---|---|
| Udupi | 3 | 8500 |
| Bangalore | 2 | 2948 |
| Mumbai | 1 | 1699 |
| Mangalore | 1 | 1600 |

**Customer ranked by total spend (window function — RANK):**
| customer_name | total_spend | spend_rank |
|---|---|---|
| Vikram Shetty | 5000 | 1 |
| Sneha Pai | 3500 | 2 |
| Asha Rao | 2948 | 3 |
| Rohan Mehta | 1699 | 4 |
| Priya Nair | 1600 | 5 |

**Best-selling product by units sold:**
| product_name | units_sold | revenue |
|---|---|---|
| Notebook Set | 15 | 2250 |
| Wireless Mouse | 3 | 1497 |
| Office Chair | 2 | 7000 |
| Bluetooth Speaker | 2 | 2400 |
| Desk Lamp | 2 | 1600 |

## Concepts Demonstrated
- **Joins**: combining customers, orders, order_items, and products across 4 tables
- **Aggregation**: SUM, COUNT with GROUP BY for revenue and order analysis
- **Window Functions**: RANK() for customer ranking, running totals using SUM() OVER()
- **Subqueries**: finding customers who spend above the average

## How to Run
Any standard SQL engine works (MySQL, PostgreSQL, SQLite):
```bash
sqlite3 ecommerce.db < 01_schema_and_data.sql
sqlite3 ecommerce.db < 02_queries.sql
```
