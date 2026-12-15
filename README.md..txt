E-commerce Sales Analysis using PostgreSQL

Project Overview

This project analyzes e-commerce sales data using PostgreSQL. The objective is to extract meaningful business insights about revenue, customers, products, payments, returns, reviews, and shipments.

Tools Used

- PostgreSQL
- pgAdmin 4
- SQL

Dataset Overview

The database contains 9 tables and 29,078 records.

Table| Records
Categories| 15
Customers| 1,500
Orders| 5,000
Order Items| 10,509
Products| 300
Payments| 5,000
Returns| 292
Reviews| 1,648
Shipments| 4,314

SQL Analysis

Completed 30 business analysis questions, including:

- Total revenue and average order value
- Monthly sales and revenue growth
- Revenue by product category
- Top-selling products
- Top-spending customers
- Payment method analysis
- Product returns and return rates
- Customer reviews and ratings
- Shipping carrier performance
- Gross profit and profit margin analysis
- Sales channel profitability

Data Quality Checks

Performed checks for:

- Duplicate customer IDs
- Duplicate order IDs
- Orders without matching customers
- Order items without matching products
- Payments without matching orders
- Returns without matching order items
- Reviews without matching products
- Shipments without matching orders
- Products without matching categories

All the checks listed above returned zero issues.

Project Structure

- SQL_Queries: SQL analysis script
- Screenshots: Query results and project screenshots
- Documentation: Supporting project documentation

Key Business Insight

The project explores sales performance, customer purchasing behavior, product profitability, return patterns, and delivery performance using SQL queries.

Author

SQL Portfolio Project