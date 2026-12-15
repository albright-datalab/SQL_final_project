# SQL_final_project
Final project from the  SQL class. It showcases database queries in business developement
BikeStores SQL Data Analysis Project

Project Overview

This project uses SQL and SQLite to explore and analyze the BikeStores relational database. The goal is to practice SQL querying, database management, and data analysis while extracting meaningful business insights from retail sales data.

The project focuses on analyzing product performance, sales revenue, customer activity, store performance, and employee sales.

Project Goals

The primary objectives of this project are to:

Import and organize the original BikeStores CSV datasets into a relational SQLite database.

Establish primary keys and foreign key relationships between tables.

Develop SQL queries using JOINs, aggregate functions, subqueries, and Common Table Expressions (CTEs).

Analyze product sales, discounted revenue, and sales volume.

Evaluate employee and store sales performance.

Identify trends and patterns that could support business decisions.

Strengthen practical SQL skills through real-world business analysis.

Database Structure

The project uses nine interconnected tables containing information about customers, products, employees, stores, orders, and inventory.

Tables

Table

Description

customers

Customer names and contact information.

orders

Customer orders, order dates, and associated store and staff information.

order_items

Individual products included in each order, including quantity, list price, and discount.

products

Product names, prices, brands, and categories.

brands

Product brand information.

categories

Product category information.

stocks

Product inventory quantities by store.

stores

Store names, locations, and contact information.

staffs

Employee information and store assignments.

Table Relationships

The database uses primary keys (PK) and foreign keys (FK) to maintain relationships between tables.

Primary Table

Primary Key

Related Table

Foreign Key

customers

customer_id

orders

customer_id

stores

store_id

orders

store_id

staffs

staff_id

orders

staff_id

stores

store_id

staffs

store_id

staffs

staff_id

staffs

manager_id

orders

order_id

order_items

order_id

products

product_id

order_items

product_id

brands

brand_id

products

brand_id

categories

category_id

products

category_id

stores

store_id

stocks

store_id

products

product_id

stocks

product_id

Composite Primary Keys:

order_items: order_id + item_id

stocks: store_id + product_id

Database Schema / ERD

<!-- Add your database relationship diagram here -->



The ERD illustrates the relationships between the nine database tables.

SQL Analysis and Queries

This section documents the SQL queries developed throughout the project and summarizes the business questions they address.

1. Product Sales Analysis

Objective: Identify the best-performing products based on sales volume and revenue.

Analysis includes:

Total units sold by product.

Total discounted revenue by product.

Product rankings by sales volume.

Product rankings by revenue.

SQL concepts:

JOIN

SUM()

COUNT()

GROUP BY

ORDER BY

ROUND()

2. Employee Sales Performance

Objective: Evaluate employee sales performance and identify which staff members generate the most revenue.

Analysis includes:

Total sales by employee.

Employee sales rankings.

Sales performance by store and state.

SQL concepts:

Multiple table JOINs.

Aggregate functions.

Common Table Expressions (CTEs).

String concatenation.

3. Store Performance Analysis

Objective: Compare sales performance across different store locations.

Analysis includes:

Total revenue by store.

Sales performance by state.

Average order value.

Comparison of store performance.

SQL concepts:

JOIN

SUM()

AVG()

GROUP BY

ORDER BY

4. Customer and Order Analysis

Objective: Examine customer purchasing behavior and order activity.

Analysis includes:

Total orders by customer.

Customer purchase frequency.

Average order value.

Identification of high-value customers.

SQL concepts:

Aggregate functions.

Multiple JOINs.

Subqueries.

CTEs.

5. Inventory Analysis

Objective: Evaluate product inventory levels across store locations.

Analysis includes:

Current stock quantities.

Products with low inventory.

Inventory distribution by store.

Products with high sales and potentially low inventory.

SQL concepts:

JOINs.

Filtering with WHERE.

Aggregate functions.

Conditional expressions.

Key Business Insights

This section will summarize the most important findings from the SQL analysis.

Examples of insights to document:

Which products generate the highest total revenue?

Which products sell the greatest number of units?

Which employees generate the most sales?

Which store locations perform best?

Which customers place the most orders?

Are there products with high sales volume but low inventory?

<!-- Add actual findings after completing each analysis. -->

Tools and Technologies

SQLite: Relational database management.

SQL: Data querying and analysis.

Python: CSV data preparation and database creation.

Google Colab: Python development environment.

DBeaver: Database management and ERD visualization.

GitHub: Project documentation and version control.

Project Structure

BikeStores-SQL-Project/
│
├── data/
│   ├── customers.csv
│   ├── orders.csv
│   ├── order_items.csv
│   ├── products.csv
│   ├── brands.csv
│   ├── categories.csv
│   ├── stocks.csv
│   ├── stores.csv
│   └── staffs.csv
│
├── database/
│   └── BikeStores_Relational.db
│
├── images/
│   └── bikestores_erd.png
│
├── queries/
│   ├── product_analysis.sql
│   ├── staff_analysis.sql
│   ├── store_analysis.sql
│   ├── customer_analysis.sql
│   └── inventory_analysis.sql
│
└── README.md

Conclusion

This project demonstrates the application of relational database design and SQL analysis to a retail business dataset. Through structured queries and data exploration, the project aims to identify meaningful patterns in sales, products, customers, employees, and store performance.

It also serves as a practical demonstration of SQL skills, including relational joins, aggregations, subqueries, and CTEs.

Future Improvements

Create additional queries to explore sales trends over time.

Analyze monthly and yearly revenue.

Compare product and brand profitability.

Develop visualizations and dashboards.

Expand analysis to identify seasonal sales patterns.
