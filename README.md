<!-- ===================================================== -->
<!--                 PROJECT HEADER                      -->
<!-- ===================================================== -->

<div align="center">

# 🚲 BikeStores SQL Data Analysis

### Exploring Retail Sales Through Relational Databases & SQL

<p>
  A data analytics project using SQLite, SQL, and Python to explore
  product performance, customer activity, employee sales, and store operations.
</p>

<br>

<img src="https://img.shields.io/badge/Database-SQLite-003B57?style=for-the-badge&logo=sqlite&logoColor=white">
<img src="https://img.shields.io/badge/Language-SQL-4479A1?style=for-the-badge&logo=postgresql&logoColor=white">
<img src="https://img.shields.io/badge/Language-Python-3776AB?style=for-the-badge&logo=python&logoColor=white">
<img src="https://img.shields.io/badge/Environment-Google%20Colab-F9AB00?style=for-the-badge&logo=googlecolab&logoColor=white">
<img src="https://img.shields.io/badge/IDE-DBeaver-382923?style=for-the-badge">

</div>

---

<!-- ===================================================== -->
<!--                   NAVIGATION                         -->
<!-- ===================================================== -->

<div align="center">

| [📌 Overview](#-project-overview) | [🎯 Goals](#-project-goals) | [🗄️ Database](#️-database-structure) |
|:---:|:---:|:---:|
| [📊 Analysis](#-sql-analysis) | [💡 Insights](#-key-business-insights) | [🛠️ Tools](#️-tools--technologies) |

</div>

---

<!-- ===================================================== -->
<!--                 PROJECT OVERVIEW                     -->
<!-- ===================================================== -->

<h2>📌 Project Overview</h2>

The **BikeStores SQL Data Analysis Project** explores a relational retail database containing information about customers, products, orders, employees, stores, and inventory.

Using SQL and SQLite, this project examines business performance and extracts meaningful insights from transactional sales data.

The project emphasizes practical SQL development, relational database design, and business-focused data analysis.

<table>
<tr>
<td align="center" width="33%">
<h2>9</h2>
<b>Database Tables</b>
</td>
<td align="center" width="33%">
<h2>11</h2>
<b>Foreign Key Relationships</b>
</td>
<td align="center" width="33%">
<h2>SQL</h2>
<b>Data Analysis</b>
</td>
</tr>
</table>

---

<!-- ===================================================== -->
<!--                   PROJECT GOALS                      -->
<!-- ===================================================== -->

<h2>🎯 Project Goals</h2>

<table>
<tr>
<td width="50%" valign="top">

<h3>🗄️ Database Development</h3>

- Import original BikeStores CSV datasets.
- Build a relational SQLite database.
- Establish primary and foreign keys.
- Understand table relationships and database design.

</td>
<td width="50%" valign="top">

<h3>📊 Business Analysis</h3>

- Analyze product sales and revenue.
- Evaluate employee performance.
- Compare store performance.
- Explore customer purchasing behavior.
- Investigate inventory levels.

</td>
</tr>
<tr>
<td width="50%" valign="top">

<h3>💻 SQL Development</h3>

- Practice multi-table JOINs.
- Use aggregate functions.
- Develop subqueries and CTEs.
- Apply filtering and sorting.
- Calculate discounted sales revenue.

</td>
<td width="50%" valign="top">

<h3>📈 Business Insights</h3>

- Identify top-selling products.
- Determine revenue contributors.
- Compare sales across locations.
- Recognize potential inventory issues.
- Translate data into business findings.

</td>
</tr>
</table>

---

<!-- ===================================================== -->
<!--                 DATABASE STRUCTURE                   -->
<!-- ===================================================== -->

<h2>🗄️ Database Structure</h2>

The BikeStores database consists of nine interconnected tables organized around retail transactions, product information, customer records, and store operations.

<h3>📋 Database Tables</h3>

<table>
<thead>
<tr>
<th>Table</th>
<th>Description</th>
<th>Primary Key</th>
</tr>
</thead>
<tbody>
<tr><td><code>customers</code></td><td>Customer contact information</td><td>customer_id</td></tr>
<tr><td><code>orders</code></td><td>Customer orders and transaction details</td><td>order_id</td></tr>
<tr><td><code>order_items</code></td><td>Products, quantities, prices, and discounts</td><td>order_id + item_id</td></tr>
<tr><td><code>products</code></td><td>Product names, prices, brands, and categories</td><td>product_id</td></tr>
<tr><td><code>brands</code></td><td>Product brand information</td><td>brand_id</td></tr>
<tr><td><code>categories</code></td><td>Product category information</td><td>category_id</td></tr>
<tr><td><code>stocks</code></td><td>Inventory quantities by store and product</td><td>store_id + product_id</td></tr>
<tr><td><code>stores</code></td><td>Store names and locations</td><td>store_id</td></tr>
<tr><td><code>staffs</code></td><td>Employee and management information</td><td>staff_id</td></tr>
</tbody>
</table>

<h3>🔗 Entity Relationship Diagram (ERD)</h3>

The following diagram illustrates the primary and foreign key relationships between the database tables.

<div align="center">

<!-- Replace this image path with your actual ERD image -->

<img src="images/bikestores_erd.png" width="100%" alt="BikeStores Entity Relationship Diagram">

<sub>Figure 1. BikeStores relational database schema.</sub>

</div>

<h3>Relationship Summary</h3>

| Relationship | Connection |
|:---|:---|
| Customers → Orders | One-to-Many |
| Stores → Orders | One-to-Many |
| Staffs → Orders | One-to-Many |
| Stores → Staffs | One-to-Many |
| Staffs → Staffs | Self-referencing management relationship |
| Orders → Order Items | One-to-Many |
| Products → Order Items | One-to-Many |
| Brands → Products | One-to-Many |
| Categories → Products | One-to-Many |
| Stores → Stocks | One-to-Many |
| Products → Stocks | One-to-Many |

**Composite Primary Keys:**
- `order_items`: order_id + item_id
- `stocks`: store_id + product_id

---

<!-- ===================================================== -->
<!--                    SQL ANALYSIS                      -->
<!-- ===================================================== -->

<h2>📊 SQL Analysis</h2>

The project explores several business questions using SQL queries and relational data analysis.

<details>
<summary><b>🚲 01. Product Sales Analysis</b></summary>

**Objective:** Identify the products generating the greatest sales volume and revenue.

Analysis includes:
- Total units sold by product.
- Total discounted revenue by product.
- Best-performing products by sales volume.
- Revenue comparisons across products.

**SQL Concepts:**

`JOIN` · `SUM()` · `COUNT()` · `GROUP BY` · `ORDER BY` · `ROUND()`

</details>

<details>
<summary><b>👥 02. Employee Sales Performance</b></summary>

**Objective:** Evaluate employee performance based on total sales revenue.

Analysis includes:
- Total sales by employee.
- Employee sales rankings.
- Sales performance by store.
- Revenue comparisons across employees.

**SQL Concepts:**

`JOIN` · `SUM()` · `GROUP BY` · `CTEs` · String Concatenation

</details>

<details>
<summary><b>🏬 03. Store Performance Analysis</b></summary>

**Objective:** Compare sales performance across store locations.

Analysis includes:
- Total revenue by store.
- Sales by state.
- Average order value.
- Store performance comparisons.

**SQL Concepts:**

`JOIN` · `SUM()` · `AVG()` · `GROUP BY` · `ORDER BY`

</details>

<details>
<summary><b>🛒 04. Customer and Order Analysis</b></summary>

**Objective:** Explore customer purchasing behavior and transaction activity.

Analysis includes:
- Total orders by customer.
- Customer purchase frequency.
- Average order value.
- High-value customer identification.

**SQL Concepts:**

`JOIN` · `COUNT()` · `SUM()` · Subqueries · CTEs

</details>

<details>
<summary><b>📦 05. Inventory Analysis</b></summary>

**Objective:** Examine inventory distribution and product availability.

Analysis includes:
- Inventory quantities by store.
- Products with low inventory.
- Inventory distribution across locations.
- High-selling products with potentially low stock.

**SQL Concepts:**

`JOIN` · `WHERE` · `GROUP BY` · Aggregate Functions

</details>

---

<!-- ===================================================== -->
<!--                 KEY BUSINESS INSIGHTS                 -->
<!-- ===================================================== -->
## 🔎 Analysis Journey & Business Findings

---

### Initial Plans

My initial plans were to create queries based on the following concepts:

\<table> \<thead> \<tr> \<th width="10%">Category\</th> \<th>Planned Query\</th> \</tr> \</thead> \<tbody> \<tr>\<td align="center">\<b>A\</b>\</td>\<td>Highest quantity of products sold ordered by qty and order by total sale.\</td>\</tr> \<tr>\<td align="center">\<b>B\</b>\</td>\<td>MIN MAX AVG discount and sale grouped by store.\</td>\</tr> \<tr>\<td align="center">\<b>C\</b>\</td>\<td>Number of orders per store listed by store name.\</td>\</tr> \<tr>\<td align="center">↳ a\</td>\<td>Break down of orders by year for that store?\</td>\</tr> \<tr>\<td align="center">↳ b\</td>\<td>Avg sale value for that store?\</td>\</tr> \<tr>\<td align="center">\<b>D\</b>\</td>\<td>State where customers live vs states where stores are located group by state, and amount sold per state.\</td>\</tr> \<tr>\<td align="center">\<b>E\</b>\</td>\<td>Staff id order quantity CTE.\</td>\</tr> \<tr>\<td align="center">↳ a\</td>\<td>And possibly Customer orders CTE.\</td>\</tr> \</tbody> \</table>

---

### How the Analysis Evolved

They evolved during the process of exploring the data in several ways. It's useful to view the data with simple queries.

In this project there were assumptions I made about the data when imagining the queries to write that were immediately less useful after running a simplified query.

Regardless of whether I can assume to know more information about a company that I am going to be processing the data for.

**For example:** I was imagining that there would be stores in several states and customers in even more states. I was wrong.

---

### 🌎 Geographic Data Exploration

I initially wrote a more complex query:

**Simple query**

That showed there were only 3 stores, one each in 3 separate states. It also showed that all the customers resided in those same states.

After processing the initial results, I queried them on a much simpler search each to confirm nothing was left out.

Those two queries were:

**Query 1 — Store locations**

*Insert store location query here.*

**Query 2 — Customer locations**

*Insert customer location query here.*

Both returned the following states:

\<table>
\<tr>
\<td align="center" width="33%">
\<h2>CA\</h2>
\<b>California\</b>
\</td>
\<td align="center" width="33%">
\<h2>NY\</h2>
\<b>New York\</b>
\</td>
\<td align="center" width="33%">
\<h2>TX\</h2>
\<b>Texas\</b>
\</td>
\</tr>
\</table>

They both returned California, New York, and Texas as the only states with stores or customers in them.

This is useful because it can tell us that all of our income is concentrated on our stores. This means that we could run a business analysis to explore the feasibility of expanding to online sale options in addition to our stores.

---

### 🏬 Store Performance Comparison

It is also important for the next figures. We need to keep in mind that our New York store does between **4 to 5 times the transactions** than the other two stores.

We can look into what is driving that difference while also seeing how the average sale at each store compares.

For the comparison of the average sales I used the following query:

*Insert average sales query here.*

---

### 📊 Final SQL Query Selections

In the end the 5 query choices where as follows. NOTE-this is with a few confirmational side queries mixed in.

\<details open>
\<summary>\<b>01. Geographic Locations and Store Activity\</b>\</summary>

State locations of stores and customers and the number of orders associated with each state and number of employees.

\</details>

\<details open>
\<summary>\<b>02. Total Discounts\</b>\</summary>

Total discount over all locations and all 3 years.

\</details>

\<details open>
\<summary>\<b>03. Average Sales and Discount Analysis\</b>\</summary>

Average sale information based on state. Including sale price, discount info ie: min, max, avg, and the discounted sale information.

\</details>

\<details open>
\<summary>\<b>04. Staff Sales Performance\</b>\</summary>

Name, state, and total sold amount for each of the staff.

\</details>

\<details open>
\<summary>\<b>05. Product Sales Analysis — 2018\</b>\</summary>

Products sold sorted by quantity and total revenue after discounts for the year 2018.

\</details>

<h2>💡 Key Business Insights</h2>

This section will document the findings discovered through SQL analysis.

<table>
<thead>
<tr>
<th>Business Question</th>
<th>Finding</th>
</tr>
</thead>
<tbody>
<tr>
<td>Which products generate the most revenue?</td>
<td><i>To be determined</i></td>
</tr>
<tr>
<td>Which products sell the most units?</td>
<td><i>To be determined</i></td>
</tr>
<tr>
<td>Which employees generate the most revenue?</td>
<td><i>To be determined</i></td>
</tr>
<tr>
<td>Which store locations perform best?</td>
<td><i>To be determined</i></td>
</tr>
<tr>
<td>Which customers place the most orders?</td>
<td><i>To be determined</i></td>
</tr>
<tr>
<td>Which products have the lowest inventory?</td>
<td><i>To be determined</i></td>
</tr>
</tbody>
</table>

---

<!-- ===================================================== -->
<!--                 TOOLS & TECHNOLOGIES                  -->
<!-- ===================================================== -->

<h2>🛠️ Tools & Technologies</h2>

<div align="center">

| Tool | Purpose |
|:---|:---|
| **SQLite** | Relational database management |
| **SQL** | Data querying and analysis |
| **Python** | CSV processing and
